extends "res://player/states/motion/in_air/in_air.gd"

var last_yvelocity

func _ready() -> void:
	current_state_blend_position = &"parameters/Live/Fall/blend_position"

func enter() -> void:
	refresh_animation()
	live_statemachine_playback.travel("Fall")

func update(_delta: float) -> void:
	if get_on_floor():
		if last_yvelocity >= 450:
			finished.emit(PLAYER_STATE.LANDING)
		else:
			var input_direction = get_input_direction()
			finished.emit(PLAYER_STATE.IDLE if input_direction.x == 0 else PLAYER_STATE.WALK)
	else:
		last_yvelocity = owner.velocity.y
	
	super.update(_delta)
