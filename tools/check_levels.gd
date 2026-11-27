extends SceneTree

const KNOWN := "#.~o=@Xmtjc"
const SOLID := "#="

var _done := false


func _process(_d: float) -> bool:
	if _done:
		return true
	_done = true
	var bad := 0
	var n := 0
	var d := DirAccess.open("res://levels")
	for f in d.get_files():
		if not f.ends_with(".txt"):
			continue
		n += 1
		var rows := _rows(FileAccess.open("res://levels/" + f, FileAccess.READ).get_as_text())
		for e in _validate(rows):
			print("FAIL levels/%s: %s" % [f, e])
			bad += 1
	print("checked %d rooms, %d problems" % [n, bad])
	quit(1 if bad > 0 else 0)
	return true


func _rows(text: String) -> Array:
	var out := []
	for line in text.split("\n"):
		var l := line.strip_edges(false, true)
		if l.length() > 0:
			out.append(l)
	return out


func _validate(rows: Array) -> Array:
	var errs := []
	if rows.size() != 12:
		errs.append("has %d rows, needs 12" % rows.size())
	var ats := 0
	var exes := 0
	for y in rows.size():
		if rows[y].length() != 24:
			errs.append("row %d has %d columns" % [y, rows[y].length()])
		for ch in rows[y]:
			if KNOWN.find(ch) < 0:
				errs.append("unknown character '%s' on row %d" % [ch, y])
			if ch == "@":
				ats += 1
			if ch == "X":
				exes += 1
	if ats != 1:
		errs.append("has %d entrances, needs 1" % ats)
	if exes != 1:
		errs.append("has %d club head spots, needs 1" % exes)
	if not errs.is_empty():
		return errs
	var start := Vector2i.ZERO
	for y in rows.size():
		var x: int = rows[y].find("@")
		if x >= 0:
			start = Vector2i(x, y)
	var seen := {start: true}
	var q := [start]
	while not q.is_empty():
		var c: Vector2i = q.pop_back()
		for dir in [Vector2i(1, 0), Vector2i(-1, 0), Vector2i(0, 1), Vector2i(0, -1)]:
			var nb: Vector2i = c + dir
			if nb.x < 0 or nb.y < 0 or nb.x >= 24 or nb.y >= 12 or seen.has(nb):
				continue
			if SOLID.find(rows[nb.y][nb.x]) >= 0:
				continue
			seen[nb] = true
			q.append(nb)
	for y in rows.size():
		for x in rows[y].length():
			if "Xmtjc".find(rows[y][x]) >= 0 and not seen.has(Vector2i(x, y)):
				errs.append("'%s' at %d,%d can't be reached" % [rows[y][x], x, y])
	return errs
