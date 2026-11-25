class_name Player
extends Actor

const SPEED := 80.0

enum S { MOVE, ATTACK, DODGE, HURT, LOCKED }

var state := S.MOVE
var state_t := 0.0
var combo := 0
var combo_window := 0.0
var buffer := ""
var buffer_t := 0.0
var iframe_t := 0.0
var dodge_cd := 0.0
var dodge_dir := Vector2.ZERO
var swing_hit := {}
var input_enabled := true
var moved_this_frame := false


func _ready() -> void:
	set_look(Game.pix_look())


func _process(delta: float) -> void:
	queue_redraw()
	if Fx.frozen():
		return
	delta = Fx.dt(delta)
	tick_effects(delta)
	state_t += delta
	iframe_t = maxf(0.0, iframe_t - delta)
	dodge_cd = maxf(0.0, dodge_cd - delta)
	combo_window = maxf(0.0, combo_window - delta)
	buffer_t = maxf(0.0, buffer_t - delta)
	if buffer_t <= 0.0:
		buffer = ""
	if input_enabled:
		_read_input()
	moved_this_frame = false
	var mv := Game.move_vec() if input_enabled else Vector2.ZERO
	match state:
		S.MOVE:
			if mv.length() > 0.1:
				facing = _snap8(mv)
				var spd := SPEED * Game.speed_mult() * (0.5 if slow_t > 0.0 else 1.0)
				move_by(mv.normalized() * spd * delta)
				moved_this_frame = true
			step_anim(delta, mv.length() > 0.1)
			if buffer == "attack":
				_start_attack()
			elif buffer == "dodge" and dodge_cd <= 0.0:
				_start_dodge(mv)
			elif buffer == "special":
				_try_special()
		S.ATTACK:
			var dur := 0.35 if combo == 3 else 0.25
			if state_t > 0.05 and state_t < 0.16:
				_apply_swing()
			if buffer == "dodge" and dodge_cd <= 0.0 and state_t > 0.1:
				_start_dodge(mv)
			elif state_t >= dur:
				state = S.MOVE
				combo_window = 0.3
				if buffer == "attack" and combo < 3:
					_start_attack()
		S.DODGE:
			move_by(dodge_dir * 240.0 * delta)
			moved_this_frame = true
			if state_t >= 0.2:
				state = S.MOVE
		S.HURT:
			if state_t >= 0.25:
				state = S.MOVE
		S.LOCKED:
			step_anim(delta, false)
	if room and room.is_hazard(position) and iframe_t <= 0.0 and state != S.DODGE:
		take_hit(4.0, Vector2.ZERO)


func _read_input() -> void:
	for a in ["attack", "dodge", "special"]:
		if Input.is_action_just_pressed(a) and not (a == "special" and fight == null):
			buffer = a
			buffer_t = 0.15
	if Input.is_action_just_pressed("dash"):
		buffer = "dodge"
		buffer_t = 0.15


static func _snap8(v: Vector2) -> Vector2:
	return Vector2.from_angle(snappedf(v.angle(), PI / 4.0))


func _start_attack() -> void:
	buffer = ""
	combo = combo + 1 if combo_window > 0.0 and combo < 3 else 1
	state = S.ATTACK
	state_t = 0.0
	swing_hit.clear()
	_frame("idle")
	Audio.play(["swing", "swing2", "swing3"][combo - 1])
	move_by(facing * 3.0)


func _start_dodge(mv: Vector2) -> void:
	buffer = ""
	state = S.DODGE
	state_t = 0.0
	dodge_dir = mv.normalized() if mv.length() > 0.1 else facing
	iframe_t = maxf(iframe_t, 0.25)
	dodge_cd = Game.dodge_cooldown()
	combo = 0
	Audio.play("dodge")


func swing_box() -> Rect2:
	var c := center() + facing * 12.0
	return Rect2(c - Vector2(10, 8), Vector2(20, 16))


func _apply_swing() -> void:
	if fight == null:
		return
	var box := swing_box()
	var dmg := (12.0 if combo == 3 else 6.0) * Game.player_dmg_mult()
	for e in fight.enemies:
		if e.dead or swing_hit.has(e):
			continue
		if box.intersects(e.hurtbox()):
			swing_hit[e] = true
			if e.take_hit(dmg, facing, combo == 3):
				Game.add_hype(2 if combo == 3 and Game.ally("symphony") else 1)
	if room and room.hit_prop(center() + facing * 12.0):
		Fx.burst(center() + facing * 14.0, [Px.C.gold], 6, self, 5)


func _try_special() -> void:
	buffer = ""
	if fight and fight.wifi_t > 0.0:
		Fx.word("NO WIFI", center() + Vector2(0, -16), Px.C.steel)
		Audio.play("back", 0.0)
		return
	if Game.hype < int(Game.SPECIAL.cost):
		Fx.word("NEED HYPE", center() + Vector2(0, -16), Px.C.steel)
		Audio.play("back", 0.0)
		return
	Game.add_hype(-int(Game.SPECIAL.cost))
	Audio.play("special", 0.0)
	Fx.word(Game.SPECIAL.name + "!", center() + Vector2(0, -18), Px.C.cyan)
	Fx.flash(Color(Px.C.cyan, 0.4), 0.15)
	for e in fight.enemies:
		if not e.dead and e.position.distance_to(position) <= 48.0:
			e.downscale(2.0)


func take_hit(pct: float, dir: Vector2) -> bool:
	if iframe_t > 0.0 or state == S.DODGE or dead:
		return false
	Game.hurt(pct)
	Audio.play("hurt")
	flash_t = 0.07
	iframe_t = 0.8
	knock = dir * 160.0
	state = S.HURT
	state_t = 0.0
	combo = 0
	Fx.shake(2, 0.12)
	Fx.hitstop(0.05)
	return true


func _draw() -> void:
	super._draw()
	sprite.visible = not (iframe_t > 0.0 and state != S.DODGE and int(iframe_t * 20.0) % 2 == 0)
	if state == S.ATTACK and state_t < 0.18:
		var c := Vector2(0, -7)
		var base := facing.angle()
		var span := 2.2
		var n := 7
		var col := Px.C.white if combo < 3 else Px.C.gold
		for i in n:
			var k := float(i) / (n - 1)
			var a := base - span / 2.0 + span * k
			var rad := 13.0 + (2.0 if combo == 3 else 0.0)
			draw_rect(Rect2((c + Vector2(cos(a), sin(a)) * rad).round(), Vector2(2, 2)), col)
		draw_line(c.round(), (c + facing * 14.0).round(), Px.C.brown, 2.0)
