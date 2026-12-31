extends "res://player/states/motion/motion.gd"


func update(_delta: float) -> void:
	# 横向阻力
	var direction :Vector2 = get_input_direction()
	if !direction.x:
		player_motor.apply_air_drag(_delta)
	
	super.update(_delta)
