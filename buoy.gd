extends Node2D

var phase := 0.0
var hit_flash := 0.0


func pose(delta: float, immunity: float) -> void:
	phase += delta * 5.0
	hit_flash = immunity
	queue_redraw()


func _draw() -> void:
	var center := Vector2(0, -28.0 - absf(sin(phase)) * 5.0)
	var outline := Color("#173b46")
	var body := Color("#fff2d4") if hit_flash > 0.0 else Color("#f76c45")
	draw_circle(center, 27, outline, true, -1.0, true)
	draw_circle(center, 22, body, true, -1.0, true)
	draw_line(center + Vector2(-14, 0), center + Vector2(14, 0), outline, 4, true)
	draw_line(center + Vector2(0, -20), center + Vector2(0, -36), outline, 5, true)
	draw_circle(center + Vector2(0, -37), 7, Color("#ffcd57"), true, -1.0, true)
