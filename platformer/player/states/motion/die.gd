extends "res://player/states/motion/motion.gd"

func _init() -> void:
	current_state_blend_position = &"parameters/Die/blend_position"

func enter() -> void:
	player_motor.stop_horization()
	refresh_animation()
	root_statemachine_playback.travel("Die")

func update(_delta: float) -> void:
	pass

# TODO: remove this
func _on_animation_finished(_anim_name: String) -> void:
	if _anim_name.begins_with("die"):
		owner.handle_die_callback()
		owner.queue_free()

func handle_input(_input_event: InputEvent) -> void:
	pass
	
