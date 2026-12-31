extends "res://player/states/motion/motion.gd"

func _init() -> void:
	current_state_blend_position = &"parameters/Live/Hit/blend_position"

func enter() -> void:
	player_motor.stop_horization()
	refresh_animation()
	live_statemachine_playback.travel("Hit")

func update(_delta: float) -> void:
	pass

func handle_input(_input_event: InputEvent) -> void:
	pass

func _on_animation_finished(_anim_name: String) -> void:
	if _anim_name.begins_with("hit"):
		finished.emit(PLAYER_STATE.IDLE if get_on_floor() else PLAYER_STATE.FALL)
