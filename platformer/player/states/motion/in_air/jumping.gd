extends "res://player/states/motion/in_air/in_air.gd"

const JUMP_VELOCITY = 400.0

func _ready() -> void:
	current_state_blend_position = &"parameters/Live/Jump/blend_position"

func init(speed: float, velocity: float) -> void:
	pass
	
func enter() -> void:
	update_look_direction(get_facing_left())
	player_motor.jump(JUMP_VELOCITY)
	refresh_animation()
	live_statemachine_playback.travel("Jump")
	
func update(_delta: float) -> void:
	if owner.is_on_floor() && owner.velocity.y == 0:
		if owner.velocity.x == 0:
			finished.emit(PLAYER_STATE.IDLE)
		else:
			finished.emit(PLAYER_STATE.WALK)
	elif owner.velocity.y > 450:
		finished.emit(PLAYER_STATE.FALL)
	
	super.update(_delta)
