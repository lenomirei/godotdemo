extends "res://player/states/motion/on_ground/crouch/crouch.gd"

func _init() -> void:
	current_state_blend_position = &"parameters/Live/CrouchIn/blend_position"

func enter() -> void:
	refresh_animation()
	live_statemachine_playback.travel("CrouchIn")

func _on_animation_finished(_anim_name: String) -> void:
	finished.emit(PLAYER_STATE.CROUCHIDLE)
