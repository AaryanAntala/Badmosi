extends Node2D

var room: Room
var player: Player
var hud: Hud
var npcs := []
var fight: Fight


func _ready() -> void:
	room = Room.new()
	room.pal = {"floor": Px.C.jade.darkened(0.2), "wall": Px.C.tan.darkened(0.3), "hazard": Px.C.teal}
	room.load_rows(Room.parse("""########################
#......................#
#..m.......t...........#
#......................#
#......................#
@...........X..........#
#......................#
#......................#
#.........m............#
#......................#
#......................#
########################"""))
	add_child(room)
	player = Player.new()
	player.room = room
	player.position = room.cell_center(room.entrance) + Vector2(16, 6)
	player.input_enabled = false
	add_child(player)
	hud = Hud.new()
	hud.mode = "fight"
	Game.main.ui.add_child(hud)
	for id in ["impulse", "eightbit", "symphony", "parvaaz"]:
		var a := Actor.new()
		a.set_look(Clubs.get_club(id).look)
		npcs.append(a)
		add_child(a)
	for i in npcs.size():
		npcs[i].position = Vector2(120 + i * 60, 70)
	Audio.play_music("hub")
	_run()


func _run() -> void:
	var tw := create_tween()
	tw.tween_property(player, "position:x", 110.0, 1.2)
	var me := Game.char_name()
	await _talk([
		{"who": me, "text": "MAIN GATE. CHAINED. AND EVERY CLUB IS OUT ON PATROL. GREAT.", "look": Game.pix_look()},
		{"who": "THE ADMIN", "text": "CIRCULAR NO. 404: FUN IS PENDING APPROVAL. EVERY CLUB NOW ANSWERS TO THIS OFFICE.", "tex": Boss.admin_tex()},
		{"who": "IMPULSE", "text": "5-6-7-COMPLY. 5-6-7-COMPLY.", "look": Clubs.get_club("impulse").look},
		{"who": "8-BIT", "text": "TODAY'S HEADLINE: EVERYTHING IS FINE, SAYS THE ADMIN.", "look": Clubs.get_club("eightbit").look},
		{"who": "SYMPHONY", "text": "SILENCE IS THE APPROVED VOLUME.", "look": Clubs.get_club("symphony").look},
		{"who": "PARVAAZ", "text": "TONIGHT'S PLAY: A SAFETY DRILL. IN THREE ACTS.", "look": Clubs.get_club("parvaaz").look},
		{"who": me, "text": "THEY'RE BRAINWASHED. ALL FOUR OF THEM.", "look": Game.pix_look()},
		{"who": me, "text": "BEAT A CLUB AT ITS OWN GAME AND IT SNAPS OUT OF IT. THEN I GO FOR THE ADMIN.", "look": Game.pix_look()},
	])
	for n in npcs:
		n.queue_free()
	Fx.word("FIGHT!", Vector2(Px.W / 2.0, 70), Px.C.red, 16)
	fight = Fight.new()
	fight.no_boss = true
	add_child(fight)
	fight.setup("admin", room, player)
	fight.spawn_enemy("member", Vector2i(18, 8))
	fight.spawn_enemy("member", Vector2i(17, 3))
	fight.banner("J: ATTACK (PRESS 3x FOR A COMBO)   K: DODGE")
	player.input_enabled = true
	Audio.play_music("fight")
	fight.won.connect(_after_fight)
	fight.lost.connect(func(): Game.attendance = 100.0; Game.goto("intro"))


func _after_fight() -> void:
	Audio.play_music("hub")
	await _talk([
		{"who": Game.char_name(), "text": "ENFORCERS DOWN. NOW THE CLUBS. AND IF A GAME IS RIGGED... HOLD F. FLIP THE TABLE.", "look": Game.pix_look()},
	])
	Game.save_run()
	Game.goto("hub")


func _talk(pages: Array) -> void:
	var d := DialogueBox.new()
	d.pages = pages
	Game.main.ui.add_child(d)
	await d.finished
