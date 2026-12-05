extends "res://player/states/motion/on_ground/on_ground.gd"

func _init() -> void:
	current_state_blend_position = &"parameters/Live/Walk/blend_position"

func enter():
	refresh_animation()
	live_statemachine_playback.travel("Walk")
	var input_direction := get_input_direction()
	update_look_direction(get_facing_left())
	

func handle_input(_input_event: InputEvent) -> void:
	if _input_event is InputEventKey:
		return super.handle_input(_input_event)

func update(_delta: float) -> void:
	player_motor.move_horization(_delta)
	var direction :Vector2 = get_input_direction()
	if !direction.x:
		finished.emit(PLAYER_STATE.IDLE)
	super.update(_delta)
