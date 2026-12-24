extends Node2D

const CELL := 32
const MAP := ["####################", "#..................#", "#..##..............#", "#..##..............#", "#..........###.....#", "#..........###.....#", "#..................#", "####################"]
var player := Vector2i(1, 1)
var bear := Vector2i(17, 5)
var fuses: Array[Vector2i] = [Vector2i(3,1), Vector2i(8,6), Vector2i(17,1)]
var move_wait := 0.0
var bear_wait := 0.0
var escaped := false

func _process(delta: float) -> void:
	move_wait = maxf(0.0, move_wait - delta)
	bear_wait = maxf(0.0, bear_wait - delta)
	if move_wait == 0.0:
		var step := Vector2i.ZERO
		if Input.is_action_pressed("ui_left"): step.x = -1
		elif Input.is_action_pressed("ui_right"): step.x = 1
		elif Input.is_action_pressed("ui_up"): step.y = -1
		elif Input.is_action_pressed("ui_down"): step.y = 1
		if step != Vector2i.ZERO and _walkable(player + step):
			player += step
			move_wait = 0.12
	for fuse in fuses.duplicate():
		if fuse == player: fuses.erase(fuse)
	if bear_wait == 0.0 and not _lit():
		var delta_cell := player - bear
		var chase := Vector2i.ZERO
		if absi(delta_cell.x) > absi(delta_cell.y): chase.x = signi(delta_cell.x)
		else: chase.y = signi(delta_cell.y)
		if _walkable(bear + chase): bear += chase
		bear_wait = 0.65
	if player == bear: player = Vector2i(1,1); bear = Vector2i(17,5); fuses = [Vector2i(3,1),Vector2i(8,6),Vector2i(17,1)]
	if fuses.is_empty() and player == Vector2i(18,6): escaped = true
	queue_redraw()

func _walkable(c: Vector2i) -> bool:
	return c.y >= 0 and c.y < MAP.size() and c.x >= 0 and c.x < MAP[c.y].length() and MAP[c.y][c.x] != "#"

func _lit() -> bool:
	var diff := player - bear
	if diff.length() > 5.0 or (diff.x != 0 and diff.y != 0): return false
	var current := bear
	var direction := Vector2i(signi(diff.x), signi(diff.y))
	while current != player:
		if not _walkable(current): return false
		current += direction
	return true

func _draw() -> void:
	for y in MAP.size():
		for x in MAP[y].length():
			var rect := Rect2(Vector2(x,y)*CELL, Vector2(CELL,CELL))
			draw_rect(rect, Color("28384b") if _walkable(Vector2i(x,y)) else Color("111923"))
			draw_rect(rect, Color("425166"), false, 1.0)
	for fuse in fuses: draw_circle(Vector2(fuse)*CELL+Vector2(16,16), 6, Color("92f0df"))
	draw_rect(Rect2(Vector2(18,6)*CELL, Vector2(CELL,CELL)), Color("26947b") if fuses.is_empty() else Color("513243"))
	var p := Vector2(player)*CELL+Vector2(16,16)
	draw_circle(p, CELL*2.7, Color(0.95,0.78,0.42,0.16))
	draw_rect(Rect2(p-Vector2(9,12),Vector2(18,24)),Color("f7a94b"))
	draw_circle(p+Vector2(0,-14),7,Color("fff1ce"))
	var b := Vector2(bear)*CELL+Vector2(16,16)
	draw_rect(Rect2(b-Vector2(12,12),Vector2(24,24)),Color("cf3647"))
	draw_string(ThemeDB.fallback_font, Vector2(12, MAP.size()*CELL+24), "Предохранители: %d / 3%s" % [3-fuses.size(), "  ПОБЕДА" if escaped else ""], HORIZONTAL_ALIGNMENT_LEFT, -1, 17, Color.WHITE)
