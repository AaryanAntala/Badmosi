class_name Hud
extends Node2D

var mode := "fight"
var goal := ""
var hold_f := 0.0
var boss: Node = null
var _t := 0.0


func _process(delta: float) -> void:
	_t += delta
	queue_redraw()


func _draw() -> void:
	draw_rect(Rect2(0, 0, Px.W, Px.TOP), Px.C.ink)
	draw_rect(Rect2(0, Px.TOP - 1, Px.W, 1), Px.C.plum)
	var att := Game.attendance
	var low := att < 30.0
	var col: Color = Px.C.lime if att >= 60 else (Px.C.gold if att >= 30 else Px.C.red)
	Px.text(self, "ATTENDANCE", Vector2(3, 3), Px.C.steel if not low or int(_t * 4) % 2 == 0 else Px.C.red)
	var bx := 66
	for i in 25:
		var filled := att >= (i + 1) * 4 - 2
		draw_rect(Rect2(bx + i * 3, 3, 2, 7), col if filled else Px.C.plum)
	Px.text(self, "%d%%" % roundi(att), Vector2(bx + 78, 3), col)
	var right := "PROXY x%d  SEM %d  %d PX" % [Game.proxies, Game.sem, Game.pixels]
	Px.text(self, right, Vector2(Px.W - Px.text_w(right) - 3, 3), Px.C.white)
	if low and int(_t * 4) % 2 == 0:
		Px.text(self, "LOW!", Vector2(bx + 104, 3), Px.C.red)
	if mode == "fight":
		Px.text(self, "L:" + Game.SPECIAL.name, Vector2(3, 13), Px.C.cyan)
		Px.text(self, "HYPE", Vector2(100, 13), Px.C.steel)
		for i in 10:
			var on := Game.hype > i
			var cost_mark := i < int(Game.SPECIAL.cost)
			draw_rect(Rect2(128 + i * 5, 14, 4, 6), (Px.C.gold if on else (Px.C.plum if cost_mark else Px.C.night)))
		var cards := "CARDS %d/%d" % [Game.club_card_count(), Clubs.ORDER.size()]
		Px.text(self, cards, Vector2(Px.W - Px.text_w(cards) - 3, 13), Px.C.mist)
	elif mode == "minigame":
		var hint := "HOLD F: " + Game.fit_words()
		Px.text(self, _fit(goal, Px.W - 6 - Px.text_w(hint) - 8), Vector2(3, 13), Px.C.gold)
		Px.text(self, "HOLD F: F", Vector2(Px.W - Px.text_w(hint) - 3, 13), Px.C.steel)
		_censor(Vector2(Px.W - Px.text_w(hint) - 3 + Px.text_w("HOLD F: F"), 13), 3)
		Px.text(self, " IT!", Vector2(Px.W - Px.text_w(" IT!") - 3, 13), Px.C.steel)
		if hold_f > 0.0:
			Px.bar(self, Rect2(Px.W - 120, 21, 117, 3), hold_f, Px.C.red)
	elif mode == "hub":
		var cards2 := "CLUB CARDS %d/%d" % [Game.club_card_count(), Clubs.ORDER.size()]
		Px.text(self, cards2, Vector2(3, 13), Px.C.gold)
		var tip := "L: MAP   WALK INTO A DOOR"
		Px.text(self, tip, Vector2(Px.W - Px.text_w(tip) - 3, 13), Px.C.cyan)
	if boss and is_instance_valid(boss) and boss.active:
		var d: Dictionary = Clubs.get_club(boss.club)
		var r := Rect2(Px.W / 2.0 - 100, Px.H - 10, 200, 6)
		Px.text_c(self, d.head, Px.W / 2.0, Px.H - 20, Px.C.white)
		Px.bar(self, r, boss.hp / boss.max_hp, Px.C.red)


func _fit(s: String, w: int) -> String:
	if Px.text_w(s) <= w:
		return s
	while s.length() > 1 and Px.text_w(s + "..") > w:
		s = s.substr(0, s.length() - 1)
	return s.strip_edges() + ".."


func _censor(pos: Vector2, n: int) -> void:
	var cols := [Px.C.pink, Px.C.violet, Px.C.gold, Px.C.cyan, Px.C.red]
	for i in n * 2:
		for j in 3:
			var c: Color = cols[(i * 3 + j + int(_t * 6)) % cols.size()]
			draw_rect(Rect2(pos + Vector2(i * 3, j * 3), Vector2(3, 3)), c)
