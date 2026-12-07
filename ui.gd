extends RefCounted
const PAPER = Color("#fff1cf")
const INK = Color("#173b46")
const TEAL = Color("#216b6a")
const GOLD = Color("#ffca68")
static func panel(base: Node, at: Vector2, extent: Vector2, tint: Color) -> ColorRect:
	var box := ColorRect.new()
	box.position = at
	box.size = extent
	box.color = tint
	box.mouse_filter = Control.MOUSE_FILTER_IGNORE
	base.add_child(box)
	return box
static func text(base: Node, title: String, at: Vector2, px: int, tint: Color) -> Label:
	var label := Label.new()
	label.text = title
	label.position = at
	label.add_theme_font_size_override("font_size",px)
	label.add_theme_color_override("font_color",tint)
	label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	base.add_child(label)
	return label
static func button(base: Node, title: String, at: Vector2, extent: Vector2, action: Callable) -> Button:
	var b := Button.new()
	b.text = title
	b.position = at
	b.custom_minimum_size = extent
	b.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	for state in ["normal","hover","pressed","disabled"]:
		var box := StyleBoxFlat.new()
		box.set_corner_radius_all(4)
		box.bg_color = {"normal":GOLD,"hover":Color("#ffdf90"),"pressed":Color("#dda45c"),"disabled":Color("#aac1b7")}[state]
		b.add_theme_stylebox_override(state,box)
		b.add_theme_color_override("font_color" if state=="normal" else "font_"+state+"_color",INK)
	b.add_theme_color_override("font_focus_color",INK)
	b.add_theme_color_override("font_hover_pressed_color",INK)
	b.add_theme_font_size_override("font_size",18)
	base.add_child(b)
	if action.is_valid(): b.pressed.connect(action)
	return b
static func header(base: Node, title: String, tagline: String) -> void:
	panel(base,Vector2.ZERO,Vector2(960,100),PAPER)
	text(base,tagline,Vector2(26,12),15,TEAL)
	text(base,title,Vector2(24,30),42,INK)
