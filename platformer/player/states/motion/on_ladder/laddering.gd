extends "res://player/states/motion/on_ladder/on_ladder.gd"

func enter() -> void:
	owner.velocity.x = 0
	live_statemachine_playback.travel("Laddering")
	
func update(_delta: float) -> void:
	var ladder_direction :Vector2 = get_input_direction()
	animation_tree.set(&"parameters/Live/Laddering/TimeScale/scale", 1.0 if ladder_direction.y != 0 else 0.0)
	super.update(_delta)

func exit() -> void:
	var animation_player = animation_player
	animation_player.speed_scale = 1
	
