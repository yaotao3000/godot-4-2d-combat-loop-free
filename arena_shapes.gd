extends Node2D

## Geometry for the open-source project. The gate is placed by the game.
func _draw() -> void:
	draw_rect(Rect2(0, 95, 960, 376), Color("#254f60"))
	draw_rect(Rect2(0, 95, 960, 103), Color("#96c0b4"))
	draw_circle(Vector2(814, 184), 47, Color("#eccc7d"))
	draw_colored_polygon(PackedVector2Array([
		Vector2(0, 284), Vector2(174, 162), Vector2(320, 289),
		Vector2(475, 221), Vector2(608, 308), Vector2(0, 322),
	]), Color("#386872"))
	for y in [232, 278, 328, 367]:
		draw_line(Vector2(0, y), Vector2(960, y), Color("#448293"), 3.0)
	draw_rect(Rect2(0, 397, 960, 74), Color("#163842"))
	draw_line(Vector2(0, 399), Vector2(960, 399), Color("#73a59e"), 3.0)
	for x in range(19, 960, 42):
		draw_line(Vector2(x, 448), Vector2(x + 17, 448), Color("#335764"), 2.0)
