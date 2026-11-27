extends CanvasLayer

var menu: MenuList
var bg: Node2D


func _ready() -> void:
	layer = 95
	process_mode = Node.PROCESS_MODE_ALWAYS
	visible = false
	bg = Backdrop.new()
	add_child(bg)


func open() -> void:
	if visible:
		return
	get_tree().paused = true
	visible = true
	var items := [{"text": "RESUME", "on": close}]
	if Game.main.screen_name == "club":
		items.append({"text": "LEAVE THE CLUB", "on": func(): _go("hub")})
	items.append({"text": "QUIT TO TITLE", "on": func(): _go("title")})
	menu = MenuList.new(items, 170)
	menu.position = Vector2(Px.W / 2.0, 100)
	menu.title = "PAUSED"
	menu.back.connect(close)
	bg.add_child(menu)
	Audio.play("back", 0.0)


func close() -> void:
	if menu:
		menu.queue_free()
		menu = null
	visible = false
	get_tree().paused = false


func _go(screen: String) -> void:
	close()
	Game.save_run()
	Game.goto(screen)


class Backdrop extends Node2D:
	func _process(_delta: float) -> void:
		queue_redraw()

	func _draw() -> void:
		draw_rect(Rect2(0, 0, Px.W, Px.H), Color(Px.C.ink, 0.8))
		Px.text_c(self, "BADMOSI", Px.W / 2.0, 36, Px.C.gold, 16)
		Px.text_c(self, "ATTENDANCE %d%%   PROXY x%d   %d PX" % [roundi(Game.attendance), Game.proxies, Game.pixels], Px.W / 2.0, 60, Px.C.mist)
		Px.text_c(self, "ESC: RESUME", Px.W / 2.0, Px.H - 20, Px.C.steel)
