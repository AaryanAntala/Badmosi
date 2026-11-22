extends Node

signal detained
signal proxy_used
signal stats_changed

const SAVE_PATH := "user://save.json"
const OPTS_PATH := "user://options.json"
const SPECIAL := {"id": "downscale", "name": "DOWNSCALE", "cost": 5}
const BADMOS := {
	"name": "BADMOS",
	"look": {"hair": "ink", "skin": "skin2", "cloth": "red", "shade": "maroon", "accent": "gold", "pants": "navy"},
}

var main: Node = null

var attendance := 100.0
var proxies := 1
var pixels := 0
var sem := 1
var hype := 0
var cards := {}
var tallies := {}
var run_time := 0.0

var opts := {"music": 0.7, "sfx": 0.8, "shake": true}


func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	_setup_input()
	load_options()


func _setup_input() -> void:
	var map := {
		"left": [KEY_A, KEY_LEFT], "right": [KEY_D, KEY_RIGHT],
		"up": [KEY_W, KEY_UP], "down": [KEY_S, KEY_DOWN],
		"attack": [KEY_J, KEY_Z, KEY_ENTER, KEY_SPACE], "dodge": [KEY_K, KEY_X],
		"special": [KEY_L, KEY_C], "fit": [KEY_F], "pause": [KEY_ESCAPE, KEY_P],
		"fullscreen": [KEY_F11],
		"accept": [KEY_J, KEY_Z, KEY_ENTER, KEY_SPACE], "cancel": [KEY_K, KEY_X],
		"dash": [],
	}
	var pads := {
		"left": [JOY_BUTTON_DPAD_LEFT], "right": [JOY_BUTTON_DPAD_RIGHT],
		"up": [JOY_BUTTON_DPAD_UP], "down": [JOY_BUTTON_DPAD_DOWN],
		"attack": [JOY_BUTTON_X], "dodge": [JOY_BUTTON_B], "dash": [JOY_BUTTON_A],
		"special": [JOY_BUTTON_Y], "pause": [JOY_BUTTON_START],
		"accept": [JOY_BUTTON_A], "cancel": [JOY_BUTTON_B],
	}
	for action in map:
		if not InputMap.has_action(action):
			InputMap.add_action(action, 0.3)
		for k in map[action]:
			var ev := InputEventKey.new()
			ev.physical_keycode = k
			InputMap.action_add_event(action, ev)
		for b in pads.get(action, []):
			var jb := InputEventJoypadButton.new()
			jb.button_index = b
			jb.device = -1
			InputMap.action_add_event(action, jb)
	var axes := {"left": [JOY_AXIS_LEFT_X, -1.0], "right": [JOY_AXIS_LEFT_X, 1.0],
		"up": [JOY_AXIS_LEFT_Y, -1.0], "down": [JOY_AXIS_LEFT_Y, 1.0]}
	for action in axes:
		var jm := InputEventJoypadMotion.new()
		jm.axis = axes[action][0]
		jm.axis_value = axes[action][1]
		jm.device = -1
		InputMap.action_add_event(action, jm)


func move_vec() -> Vector2:
	var v := Input.get_vector("left", "right", "up", "down")
	if v.length() < 0.1:
		return Vector2.ZERO
	var d := Vector2.from_angle(snappedf(v.angle(), PI / 4.0))
	return Vector2(snappedf(d.x, 0.001), snappedf(d.y, 0.001)) * minf(v.length(), 1.0)


func fit_held() -> bool:
	if Input.is_action_pressed("fit"):
		return true
	for dev in Input.get_connected_joypads():
		if Input.get_joy_axis(dev, JOY_AXIS_TRIGGER_LEFT) > 0.5 and Input.get_joy_axis(dev, JOY_AXIS_TRIGGER_RIGHT) > 0.5:
			return true
	return false


func _unhandled_input(e: InputEvent) -> void:
	if e.is_action_pressed("fullscreen"):
		var mode := DisplayServer.WINDOW_MODE_WINDOWED if DisplayServer.window_get_mode() == DisplayServer.WINDOW_MODE_FULLSCREEN else DisplayServer.WINDOW_MODE_FULLSCREEN
		DisplayServer.window_set_mode(mode)


func goto(screen: String, args := {}) -> void:
	if main:
		main.change(screen, args)


func char_name() -> String:
	return BADMOS.name


func pix_look() -> Dictionary:
	return BADMOS.look


func new_run() -> void:
	attendance = 100.0
	proxies = 1
	pixels = 0
	sem = 1
	hype = 0
	cards = {}
	tallies = {}
	run_time = 0.0
	stats_changed.emit()


func hurt(pct: float) -> void:
	if pct <= 0.0:
		return
	attendance = maxf(0.0, attendance - pct * pow(0.95, sem - 1))
	stats_changed.emit()
	if attendance <= 0.0:
		if proxies > 0:
			proxies -= 1
			attendance = 50.0
			proxy_used.emit()
			stats_changed.emit()
		else:
			detained.emit()


func heal(pct: float) -> void:
	attendance = minf(100.0, attendance + pct)
	stats_changed.emit()


func add_pixels(n: int) -> void:
	pixels = maxi(0, pixels + n)
	stats_changed.emit()


func add_hype(n: int) -> void:
	hype = clampi(hype + n, 0, 10)
	stats_changed.emit()


func player_dmg_mult() -> float:
	return 1.0 + 0.1 * (sem - 1)


func speed_mult() -> float:
	return 1.1 if ally("eightbit") else 1.0


func dodge_cooldown() -> float:
	return 0.32 if ally("impulse") else 0.4


func ally(id: String) -> bool:
	return cards.has(id)


func fine(px: int) -> int:
	add_pixels(-px)
	tally("fines", px)
	return px


func tally(key: String, n := 1) -> void:
	tallies[key] = int(tallies.get(key, 0)) + n


func card_count() -> int:
	return cards.size()


func club_card_count() -> int:
	var n := 0
	for k in cards:
		if k in Clubs.ORDER:
			n += 1
	return n


func beat_club(id: String, how: String) -> bool:
	var first := not cards.has(id)
	cards[id] = how
	if first and id == "parvaaz":
		proxies += 1
	var up := false
	if first and sem < 8:
		sem += 1
		up = true
	stats_changed.emit()
	save_run()
	return up


func straight_count() -> int:
	var n := 0
	for k in cards:
		if cards[k] == "straight":
			n += 1
	return n


func flipped_count() -> int:
	return cards.size() - straight_count()


func fit_words() -> String:
	return "F*** IT!"


static func clock(sec: float) -> String:
	return "%d:%05.2f" % [int(sec) / 60, fmod(sec, 60.0)]


func _process(delta: float) -> void:
	if main and main.screen_name in ["hub", "club", "intro"]:
		run_time += delta


func save_run() -> void:
	var d := {"attendance": attendance, "proxies": proxies, "pixels": pixels,
		"sem": sem, "cards": cards, "tallies": tallies, "run_time": run_time}
	var f := FileAccess.open(SAVE_PATH, FileAccess.WRITE)
	if f:
		f.store_string(JSON.stringify(d))


func has_save() -> bool:
	return FileAccess.file_exists(SAVE_PATH)


func load_run() -> bool:
	if not has_save():
		return false
	var d = JSON.parse_string(FileAccess.get_file_as_string(SAVE_PATH))
	if typeof(d) != TYPE_DICTIONARY:
		return false
	attendance = maxf(30.0, float(d.get("attendance", 100)))
	proxies = int(d.get("proxies", 1))
	pixels = int(d.get("pixels", 0))
	sem = int(d.get("sem", 1))
	cards = d.get("cards", {})
	tallies = d.get("tallies", {})
	run_time = float(d.get("run_time", 0.0))
	stats_changed.emit()
	return true


func save_options() -> void:
	var f := FileAccess.open(OPTS_PATH, FileAccess.WRITE)
	if f:
		f.store_string(JSON.stringify(opts))


func load_options() -> void:
	if FileAccess.file_exists(OPTS_PATH):
		var d = JSON.parse_string(FileAccess.get_file_as_string(OPTS_PATH))
		if typeof(d) == TYPE_DICTIONARY:
			for k in d:
				opts[k] = d[k]
	if has_node("/root/Audio"):
		get_node("/root/Audio").apply_volumes.call_deferred()
