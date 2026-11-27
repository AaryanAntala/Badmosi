extends Node2D

const MAP := [
	"xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx@xxxxxxxxxxxxxxxxxxx",
	"xgggggggggjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjggTgggTgggTgggTgggx",
	"xgggggggggjggggggggggggggggggggTggggggggjgffffffffffffffffTx",
	"xgggggggggjggTggggggggggggggggggggggTgggjgffffffffffffffffgx",
	"xgggggggggjgggggggggggggFFggggggggggggggjgffffffffffffffffgx",
	"xgggggggggjgggggggggggggFFggggggggggggggjgffffffffffffffffTx",
	"xgggggggggjgggggggnggggggggggg?gggggggggj5ffffffffffffffffgx",
	"ZgggggggggjgggggggggTgggggggggggggggggggjgffffffffffffffffgx",
	"xgggggggggjgggggggggggggggggggggggggggggjgffffffffffffffffgx",
	"xgggggggggjpppppppppppppppppppppppppppppjgffffffffffffffffTx",
	"xgggggggggjhhhhhhh.hhhhhh.hhhhhh.hhhhhhpjgffffffffffffffffgx",
	"xgggggg?ggjgAAAAAAmAAAAAA6AAAAAAAAAAAAApjggggggggggggggggggx",
	"xgjjjjjjjjjgAAAAAAAAAAAAAAAAAAAAAAAAAAApjjjjjjjjjjjjjjjjjggx",
	"xgj.......ggAAAAAAAAAAAAAAAAAAAAAAAAAAApj....4..........jggx",
	"xgj.VVVVV.ggAAAAAAAAAAAAAAAAAAAAAAAAAAApj.RRRRRR2RRRRRR.jggx",
	"xgj.VVVVV.ggAAAAAAAA1AAAAAAAAAAcAAAAAAApj.RRRRRRRRRRRRR.jggx",
	"xgj.VVVVV.gpppppppppppppppppppppppppppppj.RRRRRRRRRRRRR.jggx",
	"xgj.VVVVW.pppppppppppppppppppppjjjjjjjjgj.RRRRRRRRRRRRR.jggx",
	"xgj.VVVVV.pgTgggggOooooooooUUTgjkkkkkkkgj.cRRRRRRRRRRRR.jggx",
	"xgj.VVVVV.pgggTgggOooooooooUUggjKkkkkkkgj.RRRRRRRRRRRRb.jggx",
	"xgj.VVVVV.pppppppppppppppppppppjkkkkkkkgj.RRRRRRRRRRRRR.jggx",
	"xgjgIIIIIIIIIIIILIIIIIIIIIIIgggjkkkkkkkgj.RRRRRRRRRRRRR.jggx",
	"xgjgIIIIIIIIIIIIIIIIIIIIIIIIgggjvvvvvvvgj.RRRRRRRRRRRRR.jggx",
	"xgjgIIIIIIIIIIIIIIIIIIIIIIIIgggjYvvvvvvgj.RRRRRRRRRRRRR.jggx",
	"xgjjjjjjjjjjjjjjgggggggggggggggjvvvvvvvgj.RRRRRR0RRRRRR.jggx",
	"xggzggggzggggzgj...............jvvvvvvvgj...............jggx",
	"xgggqqqqqqqqqggj...............j.......gjjjjjjjjjjjjjjjjjggx",
	"xgggqqqqqqqqqggj........T......j...?...g........gggggggggggx",
	"xgggqqqqqqqqqggj...............j.......g........gggg?ggggggx",
	"xggzgggggggggzgj...............jjjjjjjjjjjjjjjjjjggggggggggx",
	"xggggggggggggggjHHHHHHHHHHHHH...BBBBBBBBBBBBBBBgjggggggggggx",
	"xggggggggggggggjHHHHHHHHHHHHH...BBBBBBBBBBBBBBBgjggggggggggx",
	"xggggggggggggggjHHHHHHH3HHH7H...BBBBBMBBuBBBBBBgjggggggggggx",
	"xggggggggTgggggjHHHHH.....................BBBBBgjgggTggggggx",
	"xggggggggggggggjHHHHH.....................BBBBBgjggggggggggx",
	"xggggggggggggggjHHHHG.....................QBBBBgjggggggggggx",
	"xggggggggggggggjHHHHH.....................BBBBBgjggggggggggx",
	"xggggggggggggggjHHHHH.....................BBBBBgjggggggggggx",
	"xggggTgggggggggjHHHHHHH8HHH9HBBBBBBB$BBBBBBBBBBgjgggggggTggx",
	"xggggggggggggggjHHHHHHHHHHHHHBBBBBBBBBBBBBBBBBBgjggggggggggx",
	"xggggggggggggggjHHHHHHHHHHHHHBBBBBBBBBBBBBBBBBBgjggggggggggx",
	"xggggggggggggggjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjggggggggggx",
	"xggggggggggggggggggggggggggggggggggggggggggggggggggggggggggx",
	"xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx",
]
const BUILDINGS := {
	"8": {"name": "MPH IMPULSE ROOM", "clubs": ["impulse"]},
	"9": {"name": "MPH SYMPHONY ROOM", "clubs": ["symphony"]},
	"0": {"name": "RAMANUJAN AUDITORIUM", "clubs": ["parvaaz"]},
	"3": {"name": "MPH 8-BIT CORNER", "clubs": ["eightbit"]},
	"6": {"name": "ARYABHATTA RECEPTION", "clubs": ["admin"]},
}
const FLAVOUR := {
	"1": ["ARYABHATTA CLASSROOMS", "EVERY ROOM BOOKED BY THE ADMIN FOR 'SAFETY BRIEFINGS'."],
	"2": ["RAMANUJAN CLASSROOMS", "LOCKED. A CIRCULAR ON THE DOOR: NO GATHERINGS OF THREE OR MORE."],
	"4": ["THINKER'S STATUE", "STILL THINKING. ABOUT CIRCULAR NO. 404, PROBABLY."],
	"5": ["FOOTBALL & CRICKET GROUND", "MATCHES CANCELLED. THE BALL IS IN THE ADMIN OFFICE."],
	"7": ["MPH SAC ROOM", "EMPTY. THE SAC WORKS FROM THE ADMIN OFFICE NOW."],
	"M": ["BHASKARA MESS", "LUNCH IS ON. NOBODY IS TALKING. IT IS VERY QUIET."],
	"O": ["KOI POND WATERFALL", "THE KOI DO NOT NEED PERMISSION. THE KOI ARE FREE."],
	"K": ["BASKETBALL COURT", "HOOPS REMOVED PENDING APPROVAL OF HEIGHT."],
	"Y": ["VOLLEYBALL & TENNIS COURT", "NET FOLDED AND FILED. FORM 7B REQUIRED."],
	"G": ["SHAPE UP (MPH GYM)", "BENCH PRESS QUEUE: 14 SENIORS. COME BACK NEXT SEM."],
	"m": ["JUSTVEND MACHINE", "OPEN ALL DAY. EATS COINS ALL DAY TOO. IT HUMS AT YOU."],
	"b": ["BADMINTON & TT HALL", "SHUTTLES STUCK IN THE ROOF: 37. NOBODY HAS A LADDER."],
	"L": ["LILAVATI HOSTEL", "GIRLS' HOSTEL. NO CLUBS IN HERE. THE GYM INSIDE HAS NO QUEUE."],
	"Z": ["PANINI BRIDGE", "THE WALKWAY TO PANINI HOSTEL. THE ADMIN PUT A TURNSTILE ON IT."],
	"u": ["TUCK SHOP", "MAGGI, CHIPS, AND A PRINTER THAT WORKS ON TUESDAYS."],
	"Q": ["HEALTH CENTRE", "THE DOCTOR PRESCRIBES CROCIN. FOR EVERYTHING."],
	"U": ["THE BIG TREE", "EVERY BATCH HAS CARVED ITS NAME HERE. THE ADMIN FINED THE TREE."],
	"$": ["BHASKARA CANTEEN", "ANNA: CHAI? CHAI. ALWAYS CHAI. OPEN TILL 2 AM, CIRCULAR OR NO CIRCULAR."],
	"c": ["COFFEE COVE", "COLD COFFEE MAKES YOU FAST. ALLEGEDLY."],
}
const WALLS := {"A": "tan", "R": "steel", "V": "olive", "I": "teal", "H": "slate", "B": "orange", "x": "brown"}
const FACADE := {
	"A": {"base": Color("dcd8cc"), "panel": Color("e6cf98"), "win": Color("3b4a5a"), "kind": "panel"},
	"R": {"base": Color("ece9e1"), "panel": Color("d9a62e"), "win": Color("1b1b22"), "kind": "slot"},
	"V": {"base": Color("efe3c2"), "panel": Color("f2dc8a"), "win": Color("3b4a5a"), "kind": "panel"},
	"I": {"base": Color("efe3c2"), "panel": Color("d9a62e"), "win": Color("3b4a5a"), "kind": "band"},
	"H": {"base": Color("eeeeea"), "panel": Color("3a5fcf"), "win": Color("2b3445"), "kind": "awning"},
	"B": {"base": Color("eeeeea"), "panel": Color("3a5fcf"), "win": Color("2b3445"), "kind": "awning"},
}
const LABELS := [
	["ARYABHATTA", 25.5, 13.1], ["RAMANUJAN", 48.5, 19.3], ["VISVESVARAYA", 6.5, 13.4], ["(HOSTEL)", 6.5, 14.4],
	["LILAVATI HOSTEL", 16.0, 22.1], ["MPH", 22.5, 30.6], ["BHASKARA", 38.5, 30.6], ["COURTYARD", 31.5, 35.3],
	["FOOTBALL & CRICKET", 50.0, 3.0], ["BASKETBALL", 35.5, 18.1], ["VOLLEY/TENNIS", 35.5, 24.6],
	["MAIN GATE", 44.5, 0.25], ["START HERE", 33.0, 2.1], ["CANTEEN", 36.5, 37.1], ["MESS", 37.5, 32.6],
	["COFFEE COVE", 31.5, 16.6], ["COFFEE COVE", 42.0, 17.1], ["SHAPE UP GYM", 23.5, 35.6], ["AUDITORIUM", 48.5, 23.1],
	["KOI POND", 22.5, 16.6], ["V121", 9.0, 16.4], ["SPORTS", 41.5, 5.0],
	["THROWBALL", 8.5, 25.2], ["TUCK SHOP", 40.5, 33.1], ["HEALTH CENTRE", 39.0, 35.3], ["PANINI BRIDGE", 3.5, 6.0],
]

var player: Player
var hud: Hud
var t := 0.0
var busy := false
var bump_cd := 0.0
var healed := false
var napped := false
var overlay: Node = null
var from := ""
var room: Room
var map_tex: ImageTexture
var guards: Array[Guard] = []
var safe_t := 2.0


func setup(args: Dictionary) -> void:
	from = args.get("from", "")


func _ready() -> void:
	y_sort_enabled = true
	room = HubRoom.new()
	room.grid.assign(MAP)
	room.visible = false
	add_child(room)
	map_tex = _bake()
	player = Player.new()
	player.room = room
	add_child(player)
	player.position = _spawn_pos()
	var cam := Camera2D.new()
	cam.limit_left = 0
	cam.limit_top = 0
	cam.limit_right = MAP[0].length() * Px.TILE
	cam.limit_bottom = Px.TOP + MAP.size() * Px.TILE
	player.add_child(cam)
	_spawn_guards()
	hud = Hud.new()
	hud.mode = "hub"
	Game.main.ui.add_child(hud)
	Audio.play_music("hub")
	if Game.attendance <= 0.0:
		Game.attendance = 50.0
	_check_unlocks()


func _exit_tree() -> void:
	get_viewport().canvas_transform = Transform2D()


func _spawn_pos() -> Vector2:
	for k in BUILDINGS:
		if from in BUILDINGS[k].clubs:
			return _stand(_front(_find(k)))
	return _gate_pos()


func _gate_pos() -> Vector2:
	return _stand(_find("@") + Vector2i.DOWN)


func _stand(c: Vector2i) -> Vector2:
	return room.cell_center(c) + Vector2(0, 4)


func _front(c: Vector2i) -> Vector2i:
	for d in [Vector2i.DOWN, Vector2i.UP, Vector2i.LEFT, Vector2i.RIGHT]:
		if not room.is_solid(c + d):
			return c + d
	return c


func _find(ch: String) -> Vector2i:
	for y in MAP.size():
		var x: int = MAP[y].find(ch)
		if x >= 0:
			return Vector2i(x, y)
	return Vector2i(27, 1)


func _check_unlocks() -> void:
	if Game.cards.has("admin"):
		return
	if Clubs.all_beaten() and from != "admin":
		_say([{"who": "8-BIT REPORTER", "text": "ALL FOUR CLUBS ARE FREE! THE ADMIN OFFICE IS OPEN: ARYABHATTA RECEPTION, BY THE FOUNTAIN LAWN.", "look": Clubs.get_club("eightbit").look}])
	elif Game.card_count() == 0 and from == "":
		_say([{"who": Game.char_name(), "text": "FOUR CLUBS, ALL BRAINWASHED BY THE ADMIN. BEAT EACH ONE AT ITS OWN GAME TO FREE IT.", "look": Game.pix_look()},
			{"who": "SECURITY", "text": "NO LOITERING ON THE PATHS, FRESHER. WE FINE.", "look": Guard.LOOK}])


func _say(pages: Array) -> void:
	busy = true
	player.input_enabled = false
	var d := DialogueBox.new()
	d.pages = pages
	Game.main.ui.add_child(d)
	await d.finished
	_free()


func _free() -> void:
	busy = false
	player.input_enabled = true
	bump_cd = 0.4
	safe_t = 2.0


func _process(delta: float) -> void:
	t += delta
	bump_cd = maxf(0.0, bump_cd - delta)
	queue_redraw()
	if busy:
		return
	safe_t = maxf(0.0, safe_t - delta)
	for gd in guards:
		gd.step(delta, player.position)
		if gd.chase_t > 0.0:
			Audio.urge(0.5)
		if gd.stop_t <= 0.0 and safe_t <= 0.0 and gd.position.distance_to(player.position) < 10.0:
			_caught(gd)
			return
	if Input.is_action_just_pressed("special"):
		_open_map()
		return
	if bump_cd > 0.0:
		return
	var mv := Game.move_vec()
	if mv.length() < 0.3:
		return
	var probe := player.position + mv.normalized() * 8.0 + Vector2(0, -3)
	var c := room.cell_of(probe)
	var ch := room.at(c)
	if ch in BUILDINGS:
		_open_board(ch)
	elif ch in FLAVOUR:
		_say([{"who": FLAVOUR[ch][0], "text": FLAVOUR[ch][1]}])
	elif ch == "?":
		_say([{"who": "DOOR SIGN", "text": "CLUB ACTIVITY IS PENDING APPROVAL. - THE ADMIN"}])
	elif ch == "W":
		_room_v121()
	elif ch == "n":
		if healed:
			_say([{"who": "AIKYAM VOLUNTEER", "text": "ALREADY PATCHED YOU UP. GO GET THEM!", "look": _aikyam()}])
		else:
			healed = true
			Game.heal(100)
			Audio.play("proxy", 0.0)
			_say([{"who": "AIKYAM VOLUNTEER", "text": "SOCIAL SERVICE! FREE CHECK-UP. ATTENDANCE BACK TO 100%.", "look": _aikyam()}])


func _room_v121() -> void:
	if napped:
		_say([{"who": Game.char_name(), "text": "BADMOSI'S OLD ROOM. STILL SMELLS OF MAGGI AND REBELLION. NOT SLEEPY ANY MORE.", "look": Game.pix_look()}])
		return
	napped = true
	Game.heal(100)
	Audio.play("proxy", 0.0)
	Game.save_run()
	_say([{"who": Game.char_name(), "text": "VISVESVARAYA V121. ONE NAP ON THE OLD BED. FULL ATTENDANCE.", "look": Game.pix_look()}])


func _aikyam() -> Dictionary:
	return {"hair": "ink", "skin": "skin3", "cloth": "lime", "shade": "green", "accent": "white", "pants": "navy"}


func _open_map() -> void:
	busy = true
	player.input_enabled = false
	var m := CampusMap.new()
	m.hub = self
	Game.main.ui.add_child(m)
	overlay = m
	Audio.play("select", 0.0)
	await m.closed
	overlay = null
	_free()


func _spawn_guards() -> void:
	var pc := room.cell_of(player.position)
	var spots: Array[Vector2i] = []
	for y in MAP.size():
		for x in MAP[y].length():
			if MAP[y][x] in "jp" and absi(x - pc.x) + absi(y - pc.y) >= 15:
				spots.append(Vector2i(x, y))
	spots.shuffle()
	for i in 3:
		var gd := Guard.new()
		gd.room = room
		gd.look = Guard.LOOK
		gd.cell = spots[i]
		gd.position = _stand(gd.cell)
		add_child(gd)
		guards.append(gd)


func _caught(gd: Guard) -> void:
	gd.stop_t = 3.0
	gd.chase_t = 0.0
	var paid := Game.fine(30)
	Game.tally("caught")
	Audio.play("whistle", 0.0)
	await _say([{"who": "SECURITY", "text": "ID CARD? ... LOITERING FINE: %d PX." % paid, "look": Guard.LOOK}])
	player.position = _gate_pos()
	Game.save_run()


func _open_board(k: String) -> void:
	busy = true
	player.input_enabled = false
	var b: Dictionary = BUILDINGS[k]
	var items := []
	for id in b.clubs:
		var d: Dictionary = Clubs.get_club(id)
		var locked: bool = id == "admin" and not Clubs.all_beaten()
		var mark := " [LOCKED: FREE ALL FOUR CLUBS]" if locked else ""
		if Game.cards.has(id):
			mark = " [STRAIGHT]" if Game.cards[id] == "straight" else " [FLIPPED]"
		var club_id: String = id
		items.append({"text": "%s %s%s" % [d.name, d.full, mark], "disabled": locked,
			"on": func(): Game.goto("club", {"id": club_id})})
	items.append({"text": "LEAVE", "on": _close_overlay})
	var m := MenuList.new(items, 300)
	m.title = b.name + " - DIRECTORY"
	m.center = false
	m.position = Vector2(Px.W / 2.0, 70)
	m.back.connect(_close_overlay)
	var bg := BoardBg.new()
	bg.add_child(m)
	Game.main.ui.add_child(bg)
	overlay = bg
	Audio.play("door", 0.0)


func _close_overlay() -> void:
	if overlay and is_instance_valid(overlay):
		overlay.queue_free()
	overlay = null
	_free()


func _bake() -> ImageTexture:
	var im := Image.create_empty(MAP[0].length() * 16, MAP.size() * 16, false, Image.FORMAT_RGBA8)
	var grass := Px.tile_tex("grass", {}).get_image()
	var path := Px.tile_tex("path", {}).get_image()
	var paving := Px.tile_tex("floor", {"floor": Px.C.grey.lerp(Px.C.sand, 0.45)}).get_image()
	var track: Color = Px.C.orange.lerp(Px.C.sand, 0.35)
	var full := Rect2i(0, 0, 16, 16)
	for y in MAP.size():
		for x in MAP[y].length():
			var ch: String = MAP[y][x]
			var p := Vector2i(x * 16, y * 16)
			im.blit_rect(grass if ch in "gT?nFfkv5oOUKYzqZ" else (path if ch == "p" else paving), full, p)
			var wc := _wall_col(x, y)
			if ch in WALLS or ch in BUILDINGS or ch in FLAVOUR or ch in "$cW":
				if ch in FACADE:
					_facade(im, p, ch, x, y)
				elif not ch in "45KYOUZ":
					im.blit_rect(Px.tile_tex("wall", {"wall": wc}).get_image(), full, p)
			match ch:
				"j":
					im.fill_rect(Rect2i(p, Vector2i(16, 16)), track)
					for q in [Vector2i(3, 2), Vector2i(11, 6), Vector2i(6, 12), Vector2i(13, 13)]:
						im.set_pixelv(p + q, track.darkened(0.15))
				"h":
					im.fill_rect(Rect2i(p + Vector2i(0, 2), Vector2i(16, 13)), Px.C.jade)
					for q in [Vector2i(2, 4), Vector2i(9, 3), Vector2i(5, 8), Vector2i(12, 9), Vector2i(7, 12)]:
						im.set_pixelv(p + q, Px.C.green)
					im.fill_rect(Rect2i(p + Vector2i(0, 14), Vector2i(16, 1)), Px.C.dark)
				"@":
					im.fill_rect(Rect2i(p, Vector2i(16, 16)), Px.C.dark)
					for i in range(1, 16, 3):
						im.fill_rect(Rect2i(p + Vector2i(i, 0), Vector2i(1, 16)), Px.C.steel)
					im.fill_rect(Rect2i(p + Vector2i(0, 7), Vector2i(16, 1)), Px.C.steel)
				"T":
					_disc(im, p + Vector2i(8, 14), 4.5, Color(Px.C.dark, 0.35))
					im.fill_rect(Rect2i(p + Vector2i(7, 10), Vector2i(2, 5)), Px.C.brown)
					_disc(im, p + Vector2i(8, 7), 7.0, Px.C.jade)
					_disc(im, p + Vector2i(7, 6), 5.0, Px.C.green)
					for q in [Vector2i(5, 4), Vector2i(9, 5), Vector2i(6, 8)]:
						im.set_pixelv(p + q, Px.C.lime)
				"?":
					im.fill_rect(Rect2i(p + Vector2i(7, 8), Vector2i(2, 8)), Px.C.brown)
					im.fill_rect(Rect2i(p + Vector2i(2, 2), Vector2i(12, 7)), Px.C.tan)
					im.fill_rect(Rect2i(p + Vector2i(4, 4), Vector2i(8, 1)), Px.C.brown)
					im.fill_rect(Rect2i(p + Vector2i(4, 6), Vector2i(6, 1)), Px.C.brown)
				"$", "c":
					im.blit_rect(Px.tile_tex("desk", {"floor": wc.darkened(0.3)}).get_image(), full, p)
					if ch == "c":
						im.fill_rect(Rect2i(p + Vector2i(6, 1), Vector2i(4, 4)), Px.C.white)
						im.fill_rect(Rect2i(p + Vector2i(7, 2), Vector2i(2, 1)), Px.C.brown)
				"m":
					im.fill_rect(Rect2i(p + Vector2i(3, 1), Vector2i(10, 15)), Px.C.red)
					im.fill_rect(Rect2i(p + Vector2i(5, 3), Vector2i(4, 8)), Px.C.cyan)
					im.fill_rect(Rect2i(p + Vector2i(10, 4), Vector2i(1, 3)), Px.C.gold)
				"o":
					im.fill_rect(Rect2i(p, Vector2i(16, 16)), Px.C.blue.darkened(0.2))
					for q in [Vector2i(2, 3), Vector2i(9, 7), Vector2i(5, 12), Vector2i(12, 13)]:
						im.fill_rect(Rect2i(p + q, Vector2i(3, 1)), Px.C.blue.lightened(0.25))
					if room.at(Vector2i(x, y - 1)) != "o":
						im.fill_rect(Rect2i(p, Vector2i(16, 2)), Px.C.grey)
					if room.at(Vector2i(x, y + 1)) != "o":
						im.fill_rect(Rect2i(p + Vector2i(0, 14), Vector2i(16, 2)), Px.C.grey)
				"O":
					im.fill_rect(Rect2i(p + Vector2i(1, 0), Vector2i(14, 16)), Px.C.grey.darkened(0.25))
					for q in [Vector2i(2, 2), Vector2i(8, 5), Vector2i(3, 10), Vector2i(10, 12)]:
						im.fill_rect(Rect2i(p + q, Vector2i(4, 3)), Px.C.grey)
					im.fill_rect(Rect2i(p + Vector2i(12, 0), Vector2i(4, 16)), Px.C.cyan.lerp(Px.C.white, 0.3))
				"W":
					im.blit_rect(Px.tile_tex("door", {"wall": wc}).get_image(), full, p)
				"z":
					_disc(im, p + Vector2i(8, 14), 4.5, Color(Px.C.dark, 0.35))
					im.fill_rect(Rect2i(p + Vector2i(7, 10), Vector2i(2, 5)), Px.C.brown)
					_disc(im, p + Vector2i(8, 7), 7.0, Px.C.jade)
					var bloom: Color = Color("f2c53d") if x % 2 == 0 else Color("d43f9a")
					for q in [Vector2i(4, 4), Vector2i(9, 3), Vector2i(11, 7), Vector2i(6, 9), Vector2i(8, 6), Vector2i(3, 8), Vector2i(12, 10)]:
						im.set_pixelv(p + q, bloom)
				"Z":
					im.fill_rect(Rect2i(p + Vector2i(0, 4), Vector2i(16, 8)), Px.C.grey)
					for i in range(0, 16, 3):
						im.fill_rect(Rect2i(p + Vector2i(i, 4), Vector2i(1, 8)), Px.C.grey.darkened(0.3))
					im.fill_rect(Rect2i(p + Vector2i(0, 3), Vector2i(16, 1)), Px.C.white)
					im.fill_rect(Rect2i(p + Vector2i(0, 12), Vector2i(16, 1)), Px.C.white)
				"4":
					im.fill_rect(Rect2i(p + Vector2i(2, 11), Vector2i(12, 5)), Px.C.grey.darkened(0.3))
					im.fill_rect(Rect2i(p + Vector2i(5, 3), Vector2i(6, 9)), Px.C.grey)
					im.fill_rect(Rect2i(p + Vector2i(6, 0), Vector2i(4, 4)), Px.C.grey.lightened(0.2))
					im.fill_rect(Rect2i(p + Vector2i(9, 3), Vector2i(2, 4)), Px.C.grey.darkened(0.2))
				_:
					if ch in FACADE or ch == "x":
						pass
					elif ch in BUILDINGS or ch in FLAVOUR:
						im.blit_rect(Px.tile_tex("door", {"wall": wc}).get_image(), full, p)
	_ground(im, _box("f"))
	_court(im, _box("k"), Color("2f5fae"), false)
	_court(im, _box("v"), Color("27509a"), true)
	_court(im, _box("q"), Px.C.sand.darkened(0.2), true)
	for q in [Vector2i(13, 18), Vector2i(15, 18), Vector2i(16, 19), Vector2i(17, 18)]:
		im.fill_rect(Rect2i(q * 16 + Vector2i(3, 4), Vector2i(10, 7)), Px.C.grey.lightened(0.2))
		im.fill_rect(Rect2i(q * 16 + Vector2i(3, 10), Vector2i(10, 1)), Px.C.grey.darkened(0.3))
	var f := _box("F")
	_disc(im, f.get_center(), 15.0, Px.C.steel)
	_disc(im, f.get_center(), 13.0, Px.C.blue)
	_disc(im, f.get_center(), 4.0, Px.C.steel)
	_disc(im, f.get_center(), 2.0, Px.C.mist)
	var u := _box("U")
	_disc(im, u.get_center() + Vector2i(0, 12), 9.0, Color(Px.C.dark, 0.35))
	im.fill_rect(Rect2i(u.get_center() + Vector2i(-3, 0), Vector2i(6, 14)), Px.C.brown)
	_disc(im, u.get_center() + Vector2i(0, -4), 15.0, Px.C.jade.darkened(0.2))
	_disc(im, u.get_center() + Vector2i(-3, -6), 11.0, Px.C.jade)
	_disc(im, u.get_center() + Vector2i(4, -2), 8.0, Px.C.green)
	for q in [Vector2i(-6, -10), Vector2i(3, -8), Vector2i(-2, 0), Vector2i(7, -4)]:
		im.set_pixelv(u.get_center() + q, Px.C.lime)
	var k := _find("K") * 16
	im.fill_rect(Rect2i(k + Vector2i(6, 4), Vector2i(2, 12)), Px.C.grey)
	im.fill_rect(Rect2i(k + Vector2i(2, 0), Vector2i(10, 6)), Px.C.white)
	im.fill_rect(Rect2i(k + Vector2i(10, 4), Vector2i(5, 2)), Px.C.red)
	var yp := _find("Y") * 16
	im.fill_rect(Rect2i(yp + Vector2i(7, 0), Vector2i(2, 16)), Px.C.grey)
	im.fill_rect(Rect2i(yp + Vector2i(9, 2), Vector2i(7, 1)), Px.C.white)
	im.fill_rect(Rect2i(yp + Vector2i(4, 1), Vector2i(3, 3)), Px.C.gold)
	var g := _find("5") * 16
	im.fill_rect(Rect2i(g + Vector2i(0, 2), Vector2i(3, 13)), Px.C.brown)
	for i in range(3, 15, 3):
		im.fill_rect(Rect2i(g + Vector2i(0, i), Vector2i(3, 1)), Px.C.tan)
	return ImageTexture.create_from_image(im)


func _wall_col(x: int, y: int) -> Color:
	for d in [Vector2i.ZERO, Vector2i.UP, Vector2i.DOWN, Vector2i.LEFT, Vector2i.RIGHT]:
		var ch := room.at(Vector2i(x, y) + d)
		if ch in FACADE:
			return FACADE[ch].base.darkened(0.3)
		if ch in WALLS:
			return Px.col(WALLS[ch]).darkened(0.25)
	return Px.C.slate


func _box(chars: String) -> Rect2i:
	var r := Rect2i()
	for y in MAP.size():
		for x in MAP[y].length():
			if MAP[y][x] in chars:
				var c := Rect2i(x * 16, y * 16, 16, 16)
				r = c if r.size == Vector2i.ZERO else r.merge(c)
	return r


func _disc(im: Image, c: Vector2i, r: float, col: Color) -> void:
	var n := ceili(r)
	for y in range(-n, n + 1):
		for x in range(-n, n + 1):
			var q := c + Vector2i(x, y)
			if x * x + y * y <= r * r and q.x >= 0 and q.y >= 0 and q.x < im.get_width() and q.y < im.get_height():
				if col.a < 1.0:
					im.set_pixelv(q, im.get_pixelv(q).blend(col))
				else:
					im.set_pixelv(q, col)


func _outline(im: Image, r: Rect2i, col: Color) -> void:
	im.fill_rect(Rect2i(r.position, Vector2i(r.size.x, 1)), col)
	im.fill_rect(Rect2i(r.position + Vector2i(0, r.size.y - 1), Vector2i(r.size.x, 1)), col)
	im.fill_rect(Rect2i(r.position, Vector2i(1, r.size.y)), col)
	im.fill_rect(Rect2i(r.position + Vector2i(r.size.x - 1, 0), Vector2i(1, r.size.y)), col)


func _facade(im: Image, p: Vector2i, ch: String, x: int, y: int) -> void:
	var f: Dictionary = FACADE[ch]
	var base: Color = f.base
	match f.kind:
		"panel":
			im.fill_rect(Rect2i(p, Vector2i(16, 16)), f.panel if (x / 2) % 3 == 0 else base)
			for q in [Vector2i(3, 5), Vector2i(10, 5)]:
				im.fill_rect(Rect2i(p + q, Vector2i(4, 5)), f.win)
		"slot":
			im.fill_rect(Rect2i(p, Vector2i(16, 16)), f.panel if x % 7 == 3 else base)
			for q in [Vector2i(3, 2), Vector2i(10, 2)]:
				im.fill_rect(Rect2i(p + q, Vector2i(2, 11)), f.win)
		"band":
			im.fill_rect(Rect2i(p, Vector2i(16, 16)), f.panel if y % 2 == 0 else base)
			for q in [Vector2i(3, 5), Vector2i(10, 5)]:
				im.fill_rect(Rect2i(p + q, Vector2i(4, 4)), f.win)
		"awning":
			im.fill_rect(Rect2i(p, Vector2i(16, 16)), base)
			for q in [Vector2i(3, 4), Vector2i(10, 4)]:
				im.fill_rect(Rect2i(p + q, Vector2i(3, 3)), f.win)
			if not room.is_solid(Vector2i(x, y + 1)):
				for i in 8:
					im.fill_rect(Rect2i(p + Vector2i(i * 2, 11), Vector2i(2, 4)), f.panel if i % 2 == 0 else Color.WHITE)
	var edge: Color = base.darkened(0.55)
	for d in [Vector2i.UP, Vector2i.DOWN, Vector2i.LEFT, Vector2i.RIGHT]:
		var n: Vector2i = Vector2i(x, y) + d
		if not _is_building(room.at(n)):
			var r: Rect2i = Rect2i(p + Vector2i(0 if d.x <= 0 else 15, 0 if d.y <= 0 else 15), Vector2i(16 if d.x == 0 else 1, 16 if d.y == 0 else 1))
			im.fill_rect(r, edge)


func _is_building(ch: String) -> bool:
	return ch in FACADE or ((ch in BUILDINGS or ch in FLAVOUR or ch in "$cW") and not ch in "45KYOUZ")


func _ground(im: Image, r: Rect2i) -> void:
	var earth := Color("a5573b")
	im.fill_rect(r, earth)
	for i in 220:
		var q := r.position + Vector2i((i * 37) % r.size.x, (i * 53) % r.size.y)
		im.set_pixelv(q, earth.darkened(0.15) if i % 3 else earth.lightened(0.12))
	var c := r.get_center()
	_disc(im, c, 22.0, Color(earth.lightened(0.1), 0.6))
	im.fill_rect(Rect2i(c.x - 22, c.y - 3, 44, 6), Px.C.sand.darkened(0.1))
	for sx in [c.x - 20, c.x + 18]:
		im.fill_rect(Rect2i(sx, c.y - 3, 2, 6), Px.C.white)
	for gx in [r.position.x + 2, r.end.x - 4]:
		im.fill_rect(Rect2i(gx, c.y - 12, 2, 24), Px.C.white)
		im.fill_rect(Rect2i(gx - 4 if gx > c.x else gx, c.y - 12, 6, 1), Px.C.white)
		im.fill_rect(Rect2i(gx - 4 if gx > c.x else gx, c.y + 11, 6, 1), Px.C.white)


func _court(im: Image, r: Rect2i, floor: Color, net: bool) -> void:
	im.fill_rect(r.grow(-1), floor)
	_outline(im, r.grow(-3), Px.C.white)
	var c := r.get_center()
	if net:
		im.fill_rect(Rect2i(c.x - 1, r.position.y + 1, 2, r.size.y - 2), Px.C.dark)
		im.fill_rect(Rect2i(c.x - 1, r.position.y + 1, 2, 1), Px.C.white)
	else:
		im.fill_rect(Rect2i(c.x, r.position.y + 3, 1, r.size.y - 6), Px.C.white)
		_disc(im, c, 6.0, Px.C.white)
		_disc(im, c, 5.0, floor)
	for x in range(r.position.x, r.end.x, 2):
		im.set_pixel(x, r.position.y, Px.C.grey)
		im.set_pixel(x, r.end.y - 1, Px.C.grey)
	for y in range(r.position.y, r.end.y, 2):
		im.set_pixel(r.position.x, y, Px.C.grey)
		im.set_pixel(r.end.x - 1, y, Px.C.grey)
	for q in [r.position, Vector2i(r.end.x - 3, r.position.y)]:
		im.fill_rect(Rect2i(q, Vector2i(3, 3)), Px.C.gold)


func _draw() -> void:
	draw_texture(map_tex, Vector2(0, Px.TOP))
	var fc := Vector2(_box("F").get_center()) + Vector2(0, Px.TOP)
	for i in 6:
		var a := t * 2.0 + i * TAU / 6.0
		draw_rect(Rect2((fc + Vector2(cos(a), sin(a)) * (6.0 + 3.0 * sin(t * 3.0 + i))).round(), Vector2.ONE), Px.C.white)
	var pond := _box("o")
	for i in 5:
		var run := t * (8.0 + i * 3.0) + i * 29.0
		var span := float(pond.size.x - 12)
		var fx := pond.position.x + 6 + pingpong(run, span)
		var fy := pond.position.y + 6 + (i * 5) % (pond.size.y - 12) + sin(t * 2.0 + i) * 2.0
		var left := fposmod(run, span * 2.0) > span
		var at := Vector2(roundf(fx), roundf(fy) + Px.TOP)
		draw_rect(Rect2(at, Vector2(3, 1)), Px.C.orange if i % 2 == 0 else Px.C.white)
		draw_rect(Rect2(at + Vector2(3 if left else -1, 0), Vector2.ONE), Px.C.red)
	var wf := _box("O")
	for i in 6:
		var wy := fposmod(t * 30.0 + i * 5.0, float(wf.size.y))
		draw_rect(Rect2(Vector2(wf.end.x - 3, wf.position.y + wy + Px.TOP), Vector2(1, 2)), Px.C.white)
	var nc := _find("n")
	draw_texture(Px.char_tex(_aikyam(), "idle" if int(t * 2) % 2 == 0 else "walk1"), Vector2(nc.x * 16, Px.TOP + nc.y * 16))
	for l in LABELS:
		Px.text_c(self, l[0], l[1] * 16.0, Px.TOP + l[2] * 16.0, Px.C.white)
	Px.text_c(self, "ADMIN", 25.5 * 16, Px.TOP + 9.4 * 16, Px.C.lime if Clubs.all_beaten() else Px.C.red)
	for k in BUILDINGS:
		var c := _find(k)
		var ids: Array = BUILDINGS[k].clubs
		var done := ids.filter(func(i): return Game.cards.has(i)).size()
		Px.text_c(self, "%d/%d" % [done, ids.size()], c.x * 16 + 8, Px.TOP + c.y * 16 - 9, Px.C.lime if done == ids.size() else Px.C.white)


class HubRoom extends Room:
	func is_solid(c: Vector2i) -> bool:
		var ch := at(c)
		return not (ch in [".", "p", "g", "j", "k", "v", "q"])


class Walker extends Node2D:
	var look := {}
	var cell := Vector2i.ZERO
	var moving := false
	var anim := 0.0
	var mark := ""

	func _process(_delta: float) -> void:
		queue_redraw()

	func _draw() -> void:
		var tex := Px.char_tex(look, ("walk1" if int(anim * 8.0) % 2 == 0 else "walk2") if moving else "idle")
		draw_rect(Rect2(-5, -1, 10, 2), Color(Px.C.dark, 0.5))
		draw_texture(tex, Vector2(-8, -tex.get_height()))
		if mark != "":
			Px.text_c(self, mark, 0, -tex.get_height() - 9, Px.C.red)


class Guard extends Walker:
	const LOOK := {"hair": "ink", "skin": "skin2", "cloth": "navy", "shade": "ink", "accent": "steel", "pants": "ink", "hat": "cap"}
	const DIRS := [Vector2i.UP, Vector2i.DOWN, Vector2i.LEFT, Vector2i.RIGHT]
	var room: Room
	var dir := Vector2i.ZERO
	var goal := Vector2i.ZERO
	var chase_t := 0.0
	var stop_t := 0.0

	func step(delta: float, p: Vector2) -> void:
		moving = stop_t <= 0.0
		if stop_t > 0.0:
			stop_t -= delta
			mark = ""
			return
		anim += delta
		var pc := room.cell_of(p)
		if _sees(pc):
			chase_t = 2.0
			goal = pc
			if Vector2(goal - cell).dot(Vector2(dir)) < 0.0:
				cell += dir
				dir = -dir
		chase_t = maxf(0.0, chase_t - delta)
		mark = "!" if chase_t > 0.0 else ""
		var to := room.cell_center(cell + dir) + Vector2(0, 4)
		position = position.move_toward(to, Player.SPEED * (0.85 if chase_t > 0.0 else 0.5) * delta)
		if position == to:
			cell += dir
			dir = _turn()

	func _path(c: Vector2i) -> bool:
		return room.at(c) in ["j", "p"]

	func _sees(pc: Vector2i) -> bool:
		var d := pc - cell
		if (d.x != 0 and d.y != 0) or absi(d.x + d.y) > 5:
			return false
		var s := Vector2i(signi(d.x), signi(d.y))
		for i in absi(d.x + d.y) + 1:
			if not _path(cell + s * i):
				return false
		return true

	func _turn() -> Vector2i:
		var opts := DIRS.filter(func(d): return d != -dir and _path(cell + d))
		if opts.is_empty():
			return -dir
		if chase_t > 0.0:
			opts.sort_custom(func(a, b): return (cell + a - goal).length_squared() < (cell + b - goal).length_squared())
			return opts[0]
		return opts.pick_random()


class BoardBg extends Node2D:
	func _ready() -> void:
		z_index = 60

	func _draw() -> void:
		draw_rect(Rect2(0, 0, Px.W, Px.H), Color(Px.C.ink, 0.75))
		Px.panel(self, Rect2(12, 50, Px.W - 24, 150), Px.C.night, Px.C.gold)
		Px.text(self, "WALK INTO A DOOR TO OPEN ITS DIRECTORY. K: LEAVE", Vector2(24, 186), Px.C.steel)


class CampusMap extends Node2D:
	signal closed
	var hub: Node
	var tt := 0.0
	var im: ImageTexture

	func _ready() -> void:
		z_index = 60
		var img := Image.create_empty(MAP[0].length() * 4, MAP.size() * 4, false, Image.FORMAT_RGBA8)
		for y in MAP.size():
			for x in MAP[y].length():
				img.fill_rect(Rect2i(x * 4, y * 4, 4, 4), _tile_col(MAP[y][x]))
		im = ImageTexture.create_from_image(img)

	func _tile_col(ch: String) -> Color:
		if ch in FACADE:
			return FACADE[ch].base.darkened(0.15)
		if ch in BUILDINGS:
			return Px.C.gold
		match ch:
			"j": return Px.C.orange.lerp(Px.C.sand, 0.35)
			"p", ".": return Px.C.grey.lerp(Px.C.sand, 0.45)
			"o", "F": return Px.C.cyan.darkened(0.25)
			"f": return Color("a5573b")
			"k", "v": return Color("2f5fae")
			"q": return Px.C.sand.darkened(0.2)
			"T", "z", "U", "h": return Px.C.jade
			"x": return Px.C.brown
			"@": return Px.C.white
		if ch in FLAVOUR or ch == "W":
			return Px.C.gold.darkened(0.3)
		return Px.C.green

	func _process(delta: float) -> void:
		tt += delta
		queue_redraw()
		if tt > 0.2 and (Input.is_action_just_pressed("cancel") or Input.is_action_just_pressed("accept") or Input.is_action_just_pressed("pause") or Input.is_action_just_pressed("special")):
			closed.emit()
			queue_free()

	func _draw() -> void:
		draw_rect(Rect2(0, 0, Px.W, Px.H), Color(Px.C.ink, 0.85))
		var o := Vector2(roundf((Px.W - im.get_width()) / 2.0), 30)
		draw_texture(im, o)
		for k in BUILDINGS:
			var c: Vector2i = hub._find(k)
			draw_rect(Rect2(o + Vector2(c) * 4, Vector2(4, 4)), Px.C.gold)
		for l in [["ARYABHATTA", 25, 12], ["RAMANUJAN", 48, 19], ["VISVES.", 6, 16], ["LILAVATI", 16, 22],
				["MPH", 22, 31], ["BHASKARA", 38, 31], ["GROUND", 50, 6], ["GATE", 40, 2]]:
			Px.text_c(self, l[0], o.x + l[1] * 4 + 2, o.y + l[2] * 4 - 3, Px.C.white)
		for gd in hub.guards:
			draw_rect(Rect2(o + gd.position / 4.0 - Vector2(1, Px.TOP / 4.0 + 2), Vector2(3, 3)), Px.C.red)
		if int(tt * 4.0) % 2 == 0:
			draw_rect(Rect2(o + hub.player.position / 4.0 - Vector2(1, Px.TOP / 4.0 + 2), Vector2(3, 3)), Px.C.white)
		Px.text_c(self, "CAMPUS MAP   YOU: WHITE   SECURITY: RED   DOORS: GOLD", Px.W / 2.0, 12, Px.C.gold)
		Px.text_c(self, "L: CLOSE", Px.W / 2.0, Px.H - 10, Px.C.steel)
