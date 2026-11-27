extends Node

const SCREENS := {
	"title": "res://scripts/ui/title.gd",
	"menu": "res://scripts/ui/main_menu.gd",
	"intro": "res://scripts/story/intro.gd",
	"hub": "res://scripts/world/hub.gd",
	"club": "res://scripts/club_room.gd",
	"ending": "res://scripts/story/ending.gd",
}

var world: Node2D
var fx_layer: Node2D
var ui: CanvasLayer
var screen: Node = null
var screen_name := ""
var _mosaic: ColorRect
var _flash: ColorRect
var _busy := false
var _pause: CanvasLayer
var _frame: SubViewportContainer
var _vp: SubViewport


func _ready() -> void:
	Game.main = self
	_fit_window.call_deferred()
	_frame = SubViewportContainer.new()
	_frame.stretch = true
	_frame.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	_frame.process_mode = Node.PROCESS_MODE_ALWAYS
	add_child(_frame)
	_vp = SubViewport.new()
	_vp.size = Vector2i(Px.W, Px.H)
	_vp.snap_2d_transforms_to_pixel = true
	_vp.snap_2d_vertices_to_pixel = true
	_vp.canvas_item_default_texture_filter = Viewport.DEFAULT_CANVAS_ITEM_TEXTURE_FILTER_NEAREST
	_frame.add_child(_vp)
	get_tree().root.size_changed.connect(_fit_frame)
	_fit_frame()

	world = Node2D.new()
	world.name = "World"
	_vp.add_child(world)
	fx_layer = Node2D.new()
	fx_layer.name = "FxLayer"
	fx_layer.z_index = 50
	world.add_child(fx_layer)
	ui = CanvasLayer.new()
	ui.layer = 45
	_vp.add_child(ui)

	var top := CanvasLayer.new()
	top.layer = 90
	_vp.add_child(top)
	_mosaic = _overlay_rect(load("res://shaders/mosaic.gdshader"))
	_mosaic.visible = false
	top.add_child(_mosaic)
	_flash = ColorRect.new()
	_flash.size = Vector2(Px.W, Px.H)
	_flash.color = Color(1, 1, 1, 0)
	_flash.mouse_filter = Control.MOUSE_FILTER_IGNORE
	top.add_child(_flash)

	_pause = preload("res://scripts/ui/pause_menu.gd").new()
	_vp.add_child(_pause)
	var tap := PauseTap.new()
	tap.main = self
	_vp.add_child(tap)

	var first := "title"
	var args := {}
	for a in OS.get_cmdline_user_args():
		if a.begins_with("--screen="):
			first = a.substr(9)
		if a.begins_with("--club="):
			args["id"] = a.substr(7)
		if a == "--fight":
			args["fight"] = true
	_swap(first, args)


func _overlay_rect(sh: Shader) -> ColorRect:
	var r := ColorRect.new()
	r.size = Vector2(Px.W, Px.H)
	r.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var m := ShaderMaterial.new()
	m.shader = sh
	r.material = m
	return r


func change(name: String, args := {}) -> void:
	if _busy:
		return
	mosaic_transition(func(): _swap(name, args))


func _swap(name: String, args: Dictionary) -> void:
	get_tree().paused = false
	if screen:
		screen.queue_free()
		world.remove_child(screen)
	for c in ui.get_children():
		c.queue_free()
	for c in fx_layer.get_children():
		c.queue_free()
	_vp.canvas_transform = Transform2D()
	var s: Node = load(SCREENS[name]).new()
	screen = s
	screen_name = name
	if s.has_method("setup"):
		s.setup(args)
	world.add_child(s)
	world.move_child(fx_layer, -1)


func mosaic_transition(mid: Callable) -> void:
	_busy = true
	_mosaic.visible = true
	var m: ShaderMaterial = _mosaic.material
	var steps := [2.0, 4.0, 8.0, 16.0]
	for b in steps:
		m.set_shader_parameter("block", b)
		await get_tree().create_timer(0.04).timeout
	_flash.color = Color(Px.C.ink, 1.0)
	mid.call()
	await get_tree().process_frame
	_flash.color = Color(1, 1, 1, 0)
	steps.reverse()
	for b in steps:
		m.set_shader_parameter("block", b)
		await get_tree().create_timer(0.04).timeout
	_mosaic.visible = false
	m.set_shader_parameter("block", 1.0)
	Audio.play("door", 0.0, -8.0)
	_busy = false


func flash(color: Color, sec: float) -> void:
	_flash.color = color
	var tw := create_tween()
	tw.tween_property(_flash, "color:a", 0.0, sec)


func _fit_window() -> void:
	if OS.has_feature("web") or DisplayServer.get_name() == "headless":
		return
	var free := DisplayServer.screen_get_usable_rect()
	var k := maxi(1, mini(floori(free.size.x / float(Px.W)), floori((free.size.y - 40) / float(Px.H))))
	var want := Vector2i(Px.W * k, Px.H * k)
	var win := get_window()
	if win.size.x > want.x or win.size.y > want.y:
		win.size = want
		win.position = free.position + (free.size - want) / 2


func _fit_frame() -> void:
	var win := Vector2(get_tree().root.size)
	var k := maxi(1, mini(floori(win.x / Px.W), floori(win.y / Px.H)))
	_frame.stretch_shrink = k
	_frame.size = Vector2(Px.W * k, Px.H * k)
	_frame.position = ((win - _frame.size) / 2.0).floor()


func pausable() -> bool:
	return screen_name in ["hub", "club", "intro"]


class PauseTap extends Node:
	var main: Node

	func _unhandled_input(e: InputEvent) -> void:
		if e.is_action_pressed("pause") and not get_tree().paused and main.pausable() and not main._busy:
			get_viewport().set_input_as_handled()
			main._pause.open()
