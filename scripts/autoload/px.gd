extends Node

const W := 384
const H := 216
const TOP := 24
const TILE := 16
const COLS := 24
const ROWS := 12

const C := {
	"ink": Color("140f1d"), "night": Color("22182f"), "plum": Color("3b2a4d"),
	"slate": Color("4b5a7a"), "steel": Color("7d8fb3"), "mist": Color("c3d0e6"),
	"white": Color("f4f1e8"), "red": Color("e2384a"), "tele": Color("ffffff"),
	"orange": Color("f27d2e"), "gold": Color("f6c445"), "lime": Color("9bdc4b"),
	"green": Color("3a9e58"), "teal": Color("2b7f86"), "cyan": Color("5fd3e0"),
	"blue": Color("3a5fcf"), "violet": Color("8c4fd6"), "pink": Color("f07ab5"),
	"brown": Color("7a4a33"), "tan": Color("c98e5f"), "dark": Color("0b0910"),
	"skin1": Color("f2c49b"), "skin2": Color("c68a5c"), "skin3": Color("8d5a3b"),
	"grey": Color("8a8580"), "olive": Color("6f7d3a"), "navy": Color("1f2a55"),
	"maroon": Color("7a2236"), "sand": Color("e6cf98"), "jade": Color("1f6e5a"),
}

var font: FontFile
var _cache := {}

const BODY := [
	"................",
	".....kkkkkk.....",
	"....khhhhhhk....",
	"...khhhhhhhhk...",
	"...ahssssssha...",
	"...asessssesa...",
	"...kssssssssk...",
	"....ksseessk....",
	".....kkkkkk.....",
	"....kccccccdk...",
	"...kcccaacccdk..",
	"...sccccccccds..",
	"....kpppppppk...",
]
const LEGS := {
	"idle": ["....kppk.kppk...", "....kppk.kppk...", "....kbbk.kbbk..."],
	"walk1": ["....kppk.kppk...", "....kbbk.kppk...", ".........kbbk..."],
	"walk2": ["....kppk.kppk...", "....kppk.kbbk...", "....kbbk........"],
}
const MINI := [
	"............",
	"...kkkkkk...",
	"..khhhhhhk..",
	"..ksesssesk.",
	"..kssssssk..",
	"...kkkkkk...",
	"..kccaaccdk.",
	".scccccccds.",
	"..kppppppk..",
]
const MINI_LEGS := {
	"idle": ["..kpk..kpk..", "..kbk..kbk..", "............"],
	"walk1": ["..kbk..kpk..", ".......kbk..", "............"],
	"walk2": ["..kpk..kbk..", "..kbk.......", "............"],
}
const HATS := {
	"none": ["................", "................", "................", "................"],
	"crown": ["................", "....a..a..a.....", "....aaaaaaa.....", "....kkkkkkk....."],
	"cap": ["................", "................", "....kkkkkkk.....", "...kaaaaaaaaa..."],
	"visor": ["................", "................", "................", "..kaaaaaaaaaak.."],
	"headset": ["................", "....kkkkkkkk....", "...k........k...", "..ak........ka.."],
	"horns": ["................", "...a........a...", "...ka......ak...", "....k......k...."],
}
const STYLES := {
	"long": {4: "..kh........hk..", 5: "..kh........hk..", 6: "..kh........hk..", 7: "...kh......hk...", 8: "....k......k...."},
	"spiky": {0: "....h..hh..h....", 1: "....hhhhhhhh...."},
	"ponytail": {3: ".............ak.", 4: ".............hhk", 5: "..............hk", 6: "..............hk"},
}
const FACES := {
	"shades": {4: "....kwkkkkwk....", 5: ".....kk..kk....."},
	"moustache": {7: "......hhhh......"},
}
const PROPS := {
	"headphones": {1: "....kaaaaaak....", 4: "..kk........kk..", 5: "..aa........aa..", 6: "..kk........kk.."},
	"mic": {7: ".............GG.", 8: ".............GG.", 9: "..............k.", 10: "..............k.", 11: "..............k."},
	"pencil": {6: "..............k.", 7: "..............T.", 8: "..............Y.", 9: "..............Y.", 10: "..............Y.", 11: "..............R."},
}
const BADGES := {
	"star": {9: ".......Y........", 10: "......YYY.......", 11: "......Y.Y......."},
}


func _ready() -> void:
	font = load("res://assets/fonts/pix5x7.fnt")


func col(name: String) -> Color:
	return C.get(name, Color.MAGENTA)


func img(rows: Array, pal: Dictionary) -> Image:
	var h := rows.size()
	var w := 0
	for r in rows:
		w = maxi(w, r.length())
	var im := Image.create_empty(w, h, false, Image.FORMAT_RGBA8)
	for y in h:
		var r: String = rows[y]
		for x in r.length():
			var ch := r[x]
			if pal.has(ch):
				im.set_pixel(x, y, pal[ch])
	return im


func tex_from(key: String, rows: Array, pal: Dictionary) -> Texture2D:
	if _cache.has(key):
		return _cache[key]
	var t := ImageTexture.create_from_image(img(rows, pal))
	_cache[key] = t
	return t


func char_pal(look: Dictionary) -> Dictionary:
	return {
		"k": C.dark, "e": C.dark,
		"h": col(look.get("hair", "brown")), "s": col(look.get("skin", "skin2")),
		"c": col(look.get("cloth", "steel")), "d": col(look.get("shade", "slate")),
		"a": col(look.get("accent", "gold")), "p": col(look.get("pants", "navy")),
		"b": col(look.get("shoes", "white")), "w": C.white,
		"G": C.steel, "L": C.slate, "Y": C.gold, "R": C.red, "T": C.tan,
	}


func char_tex(look: Dictionary, frame := "idle") -> Texture2D:
	var hat: String = look.get("hat", "none")
	var key := "char:%s:%s" % [str(look.hash()), frame]
	if _cache.has(key):
		return _cache[key]
	var rows: Array = []
	if look.get("mini", false):
		rows.append_array(MINI)
		rows.append_array(MINI_LEGS.get(frame, MINI_LEGS.idle))
		return tex_from(key, rows, char_pal(look))
	if hat != "none":
		rows.append_array(HATS[hat])
	var top := rows.size()
	rows.append_array(BODY)
	rows.append_array(LEGS.get(frame, LEGS.idle))
	for table in [[STYLES, "style"], [FACES, "face"], [PROPS, "prop"], [BADGES, "badge"]]:
		var ov: Dictionary = table[0].get(look.get(table[1], ""), {})
		for y in ov:
			var r: String = rows[top + y]
			var o: String = ov[y]
			for x in o.length():
				if o[x] != ".":
					r[x] = o[x]
			rows[top + y] = r
	return tex_from(key, rows, char_pal(look))


func tile_tex(kind: String, pal: Dictionary) -> Texture2D:
	var key := "tile:%s:%s" % [kind, str(pal.hash())]
	if _cache.has(key):
		return _cache[key]
	var im := Image.create_empty(16, 16, false, Image.FORMAT_RGBA8)
	var a: Color = pal.get("floor", C.plum)
	var b: Color = pal.get("floor2", a.darkened(0.15))
	var w: Color = pal.get("wall", C.slate)
	var w2: Color = pal.get("wall2", w.darkened(0.35))
	match kind:
		"floor":
			im.fill(a)
			for i in 16:
				im.set_pixel(i, 15, b)
				im.set_pixel(15, i, b)
			im.set_pixel(4, 5, b); im.set_pixel(11, 9, b); im.set_pixel(7, 12, b)
		"wall":
			im.fill(w)
			for y in 16:
				for x in 16:
					var row := y / 4
					var off := 4 if row % 2 == 1 else 0
					if y % 4 == 3 or (x + off) % 8 == 7:
						im.set_pixel(x, y, w2)
			for x in 16:
				im.set_pixel(x, 0, w.lightened(0.25))
		"hazard":
			im.fill(a)
			var hz: Color = pal.get("hazard", C.teal)
			for y in range(2, 14):
				for x in range(2, 14):
					if (x + y) % 4 < 2:
						im.set_pixel(x, y, hz)
		"prop":
			im.fill(a)
			for y in range(3, 15):
				for x in range(2, 14):
					im.set_pixel(x, y, C.brown if (x == 2 or x == 13 or y == 3 or y == 14 or x == y) else C.tan)
		"desk":
			im.fill(a)
			for y in range(4, 13):
				for x in range(0, 16):
					im.set_pixel(x, y, C.dark if (y == 4 or y == 12) else C.brown)
			for x in range(1, 15):
				im.set_pixel(x, 5, C.tan)
		"door":
			im.fill(w2)
			for y in range(2, 16):
				for x in range(3, 13):
					im.set_pixel(x, y, C.brown if (x != 3 and x != 12) else C.dark)
			im.set_pixel(10, 9, C.gold)
		"grass":
			im.fill(C.green)
			var g2: Color = C.green.darkened(0.2)
			for p in [Vector2i(3, 4), Vector2i(10, 2), Vector2i(6, 11), Vector2i(13, 13), Vector2i(1, 9)]:
				im.set_pixel(p.x, p.y, g2); im.set_pixel(p.x, p.y + 1, g2)
				im.set_pixel(p.x + 1, p.y - 1, C.lime)
		"path":
			im.fill(C.sand)
			for p in [Vector2i(2, 3), Vector2i(9, 7), Vector2i(5, 12), Vector2i(13, 1)]:
				im.set_pixel(p.x, p.y, C.tan)
		_:
			im.fill(Color.MAGENTA)
	var t := ImageTexture.create_from_image(im)
	_cache[key] = t
	return t


func dot(c: Color, size := 1) -> Texture2D:
	var key := "dot:%s:%d" % [c.to_html(), size]
	if _cache.has(key):
		return _cache[key]
	var im := Image.create_empty(size, size, false, Image.FORMAT_RGBA8)
	im.fill(c)
	var t := ImageTexture.create_from_image(im)
	_cache[key] = t
	return t


func text_w(text: String, size := 8) -> int:
	return text.length() * 6 * (size / 8)


func panel(ci: CanvasItem, r: Rect2, fill: Color = C.night, edge: Color = C.mist) -> void:
	ci.draw_rect(r, C.dark)
	ci.draw_rect(r.grow(-1), edge)
	ci.draw_rect(r.grow(-2), fill)


func text(ci: CanvasItem, s: String, pos: Vector2, color: Color = C.white, size := 8, shadow := true) -> void:
	var base := pos + Vector2(0, 8 * (size / 8))
	if shadow:
		ci.draw_string(font, base + Vector2(1, 1), s, HORIZONTAL_ALIGNMENT_LEFT, -1, size, C.dark)
	ci.draw_string(font, base, s, HORIZONTAL_ALIGNMENT_LEFT, -1, size, color)


func text_c(ci: CanvasItem, s: String, cx: float, y: float, color: Color = C.white, size := 8, shadow := true) -> void:
	text(ci, s, Vector2(roundi(cx - text_w(s, size) / 2.0), y), color, size, shadow)


func bar(ci: CanvasItem, r: Rect2, frac: float, fill: Color, back: Color = C.dark) -> void:
	ci.draw_rect(r, C.dark)
	ci.draw_rect(r.grow(-1), back)
	var inner := r.grow(-1)
	var w := floorf(inner.size.x * clampf(frac, 0.0, 1.0))
	ci.draw_rect(Rect2(inner.position, Vector2(w, inner.size.y)), fill)
