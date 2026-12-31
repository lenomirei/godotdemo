extends "res://player/states/motion/on_ground/crouch/crouch.gd"

func _ready() -> void:
	current_state_blend_position = &"parameters/Live/Crouch/blend_position"
	live_statemachine_playback.state_started.connect(_state_started, CONNECT_DEFERRED)

func _state_started(state_name: String) -> void:
	if state_name == &"CrouchIdle":
		finished.emit(PLAYER_STATE.CROUCHIDLE)

func enter() -> void:
	refresh_animation()
	live_statemachine_playback.travel("CrouchIdle")

func update(_delta: float) -> void:
	player_motor.apply_horizontal_drag(_delta)
	var input_direction: Vector2 = get_input_direction()
	if input_direction.x != 0:
		finished.emit(PLAYER_STATE.CROUCHWALK)
	
	super.update(_delta)
