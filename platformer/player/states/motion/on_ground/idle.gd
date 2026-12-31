extends "on_ground.gd"

func _init() -> void :
	current_state_blend_position = &"parameters/Live/Idle/blend_position"

func enter() -> void:
	print("idle!")
	refresh_animation()
	live_statemachine_playback.travel("Idle")

func update(_delta: float) -> void:
	player_motor.apply_horizontal_drag(_delta)
	var input_direction: Vector2 = get_input_direction()
	if input_direction.x != 0:
		finished.emit(PLAYER_STATE.WALK)
	
	super.update(_delta)
