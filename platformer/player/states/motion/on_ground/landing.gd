extends "res://player/states/motion/on_ground/on_ground.gd"

func _ready() -> void:
	current_state_blend_position =  &"parameters/Live/Landing/blend_position"

func enter() -> void:
	refresh_animation()
	live_statemachine_playback.travel("Landing")
	
func handle_input(_input_event: InputEvent) -> void:
	if _input_event.is_action_pressed("rolling"):
		finished.emit(PLAYER_STATE.ROLLING)

func update(_delta: float) -> void:
	player_motor.apply_horizontal_drag(_delta)

func _on_animation_finished(_anim_name: String) -> void:
	finished.emit(PLAYER_STATE.IDLE)
