extends Node

const SCREENS := {}

var world: Node2D
var fx_layer: Node2D
var ui: CanvasLayer
var screen: Node = null
var screen_name := ""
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



func change(name: String, args := {}) -> void:
	_swap(name, args)


func _swap(name: String, args: Dictionary) -> void:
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
