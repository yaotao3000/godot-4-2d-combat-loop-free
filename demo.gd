extends Node2D

const Ui := preload("ui.gd")
const Combat := preload("combat_rules.gd")
const CENTER := 510.0

var combat := Combat.new()
var target := preload("buoy.gd").new()
var elapsed := 0.0
var health: Label
var state_label: Label
var status: Label
var damage: Label
var strike_button: Button


func _ready() -> void:
	add_child(preload("arena_shapes.gd").new())
	Ui.header(self, "Bell practice", "GODOT 4.6   /   MIT COMBAT DRILL")
	health = Ui.text(self, "", Vector2(728, 17), 25, Ui.INK)
	state_label = Ui.text(self, "", Vector2(728, 60), 17, Ui.TEAL)
	Ui.panel(self, Vector2(CENTER - Combat.REACH, 429), Vector2(2 * Combat.REACH, 8), Ui.GOLD)
	Ui.panel(self, Vector2(CENTER - Combat.REACH, 411), Vector2(5, 23), Ui.GOLD)
	Ui.panel(self, Vector2(CENTER + Combat.REACH - 5, 411), Vector2(5, 23), Ui.GOLD)
	target.position = Vector2(CENTER - 245.0, 420)
	add_child(target)
	damage = Ui.text(self, "−1", Vector2.ZERO, 32, Ui.GOLD)
	damage.add_theme_constant_override("outline_size", 6)
	damage.add_theme_color_override("font_outline_color", Ui.INK)
	Ui.panel(self, Vector2(0, 471), Vector2(960, 149), Ui.INK)
	status = Ui.text(self, "", Vector2(26, 487), 21, Ui.PAPER)
	Ui.text(self, "Press Space when the buoy crosses the gate.", Vector2(26, 553), 17, Ui.PAPER)
	strike_button = Ui.button(self, "Ring bell", Vector2(568, 533), Vector2(180, 54), ring)
	Ui.button(self, "Restart", Vector2(762, 533), Vector2(170, 54), restart)
	restart()


func _physics_process(delta: float) -> void:
	combat.advance(delta)
	if combat.hp > 0:
		elapsed += delta
		target.position.x = CENTER - 245.0 * cos(elapsed * 2.7)
	target.pose(delta, combat.immunity_left)
	damage.visible = combat.immunity_left > 0.0
	damage.position = target.position + Vector2(-18, -115 + combat.immunity_left * 60)
	sync_state_label()


func _unhandled_key_input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed and not event.echo and event.physical_keycode == KEY_SPACE:
		ring()
		get_viewport().set_input_as_handled()


func ring() -> void:
	match combat.ring(target.position.x - CENTER):
		Combat.Hit.LANDED:
			status.text = "Clean ring! The buoy flashes." if combat.hp > 0 else "Three clean rings. Drill complete."
			sync_health()
		Combat.Hit.MISS:
			status.text = "Outside the gate. Try the next pass."
		Combat.Hit.IMMUNE:
			status.text = "The buoy is still protected."
		Combat.Hit.COOLING:
			status.text = "The bell is still recovering."
	sync_state_label()


func restart() -> void:
	combat.reset()
	elapsed = 0.0
	target.position.x = CENTER - 245.0
	target.pose(0.0, 0.0)
	damage.hide()
	status.text = "Watch the buoy. Ring when it reaches the gate."
	sync_health()
	sync_state_label()


func sync_health() -> void:
	health.text = "Buoy   %d / %d" % [combat.hp, Combat.MAX_HP]
	strike_button.disabled = combat.hp == 0


func sync_state_label() -> void:
	match combat.strike_state():
		Combat.Strike.COMPLETE:
			state_label.text = "Drill complete"
		Combat.Strike.COOLING:
			state_label.text = "Bell recovers · %.2fs" % combat.recovery_left
		Combat.Strike.READY:
			state_label.text = "Buoy protected" if combat.immunity_left > 0.0 else "Bell ready"
