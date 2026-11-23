extends Node2D

var menu: MenuList
var t := 0.0


func _ready() -> void:
	Audio.play_music("title")
	Audio.prewarm()
	var items := [
		{"text": "NEW GAME", "on": _new_game},
		{"text": "CONTINUE", "on": _continue, "disabled": not Game.has_save()},
		{"text": "HOW TO PLAY", "on": _how_to_play},
	]
	if OS.get_name() != "Web":
		items.append({"text": "QUIT", "on": func(): get_tree().quit()})
	menu = MenuList.new(items, 170)
	menu.position = Vector2(Px.W / 2.0, 112)
	menu.back.connect(func(): Game.goto("title"))
	menu.sel = 1 if Game.has_save() else 0
	add_child(menu)


func _new_game() -> void:
	Game.new_run()
	Game.save_run()
	Game.goto("intro")


func _continue() -> void:
	if Game.load_run():
		Game.goto("hub")


func _how_to_play() -> void:
	menu.active = false
	menu.visible = false
	var d := DialogueBox.new()
	d.pages = [
		{"who": "HOW TO PLAY", "text": "WASD OR ARROWS TO WALK. WALK INTO A DOOR TO OPEN A CLUB. BEAT A CLUB AT ITS OWN GAME TO FREE IT."},
		{"who": "HOW TO PLAY", "text": "J ATTACKS (3-HIT COMBO), K DODGES, L IS YOUR SPECIAL ONCE YOU HAVE HYPE."},
		{"who": "HOW TO PLAY", "text": "ATTENDANCE IS YOUR HEALTH. AT 0% YOU ARE DETAINED. A PROXY IS AN EXTRA LIFE."},
		{"who": "HOW TO PLAY", "text": "HAD ENOUGH OF A MINIGAME? HOLD F TO FLIP THE TABLE AND FIGHT THE CLUB INSTEAD."},
	]
	add_child(d)
	await d.finished
	menu.visible = true
	menu.active = true


func _process(delta: float) -> void:
	t += delta
	queue_redraw()


func _draw() -> void:
	draw_rect(Rect2(0, 0, Px.W, Px.H), Px.C.ink)
	for i in 40:
		var x := (i * 61) % Px.W
		var y := (i * 37) % 110
		if (i + int(t * 3.0)) % 7 != 0:
			draw_rect(Rect2(x, y, 1, 1), Px.C.mist if i % 3 else Px.C.gold)
	Px.text_c(self, "BADMOSI", Px.W / 2.0, 26, Px.C.gold, 32)
	Px.text_c(self, "THE ADMIN HAS BRAINWASHED EVERY CLUB", Px.W / 2.0, 62, Px.C.steel)
	Px.text_c(self, "FREE THEM", Px.W / 2.0, 74, Px.C.red)
	Px.text_c(self, "IIIT-B  -  PIXEL EDITION", Px.W / 2.0, Px.H - 16, Px.C.plum)
