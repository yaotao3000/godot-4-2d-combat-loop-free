extends RefCounted

enum Hit { LANDED, MISS, IMMUNE, COOLING, COMPLETE }
enum Strike { READY, COOLING, COMPLETE }

const MAX_HP := 3
const REACH := 75.0
const I_FRAMES := 0.40
const RECOVERY := 0.16

var hp := MAX_HP
var immunity_left := 0.0
var recovery_left := 0.0


func strike_state() -> Strike:
	if hp == 0:
		return Strike.COMPLETE
	if recovery_left > 0.0:
		return Strike.COOLING
	return Strike.READY


func advance(delta: float) -> void:
	immunity_left = maxf(0.0, immunity_left - delta)
	recovery_left = maxf(0.0, recovery_left - delta)


func ring(offset_x: float) -> Hit:
	match strike_state():
		Strike.COMPLETE:
			return Hit.COMPLETE
		Strike.COOLING:
			return Hit.COOLING
	recovery_left = RECOVERY
	if absf(offset_x) > REACH:
		return Hit.MISS
	if immunity_left > 0.0:
		return Hit.IMMUNE
	hp -= 1
	immunity_left = I_FRAMES
	return Hit.LANDED


func reset() -> void:
	hp = MAX_HP
	immunity_left = 0.0
	recovery_left = 0.0
