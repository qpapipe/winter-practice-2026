extends Node2D

const CELL := 32
const MAP := [
	"####################",
	"#..................#",
	"#..##..............#",
	"#..##..............#",
	"#..........###.....#",
	"#..........###.....#",
	"#..................#",
	"####################"
]
var player := Vector2i(1, 1)
var move_wait := 0.0

func _process(delta: float) -> void:
	move_wait = maxf(0.0, move_wait - delta)
	if move_wait == 0.0:
		var step := Vector2i.ZERO
		if Input.is_action_pressed("ui_left"):
			step.x = -1
		elif Input.is_action_pressed("ui_right"):
			step.x = 1
		elif Input.is_action_pressed("ui_up"):
			step.y = -1
		elif Input.is_action_pressed("ui_down"):
			step.y = 1
		if step != Vector2i.ZERO and _walkable(player + step):
			player += step
			move_wait = 0.12
	queue_redraw()

func _walkable(cell: Vector2i) -> bool:
	return cell.y >= 0 and cell.y < MAP.size() and cell.x >= 0 and cell.x < MAP[cell.y].length() and MAP[cell.y][cell.x] != "#"

func _draw() -> void:
	for y in MAP.size():
		for x in MAP[y].length():
			var cell := Vector2i(x, y)
			var rect := Rect2(Vector2(x, y) * CELL, Vector2(CELL, CELL))
			draw_rect(rect, Color("28384b") if _walkable(cell) else Color("111923"))
			draw_rect(rect, Color("425166"), false, 1.0)
	var p := Vector2(player) * CELL + Vector2(CELL * 0.5, CELL * 0.5)
	draw_rect(Rect2(p - Vector2(9, 12), Vector2(18, 24)), Color("f7a94b"))
	draw_circle(p + Vector2(0, -14), 7, Color("fff1ce"))
