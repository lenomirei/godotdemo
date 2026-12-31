extends "res://player/states/motion/on_ground/on_ground.gd"

var handle_pre_attack: bool = false

func enter() -> void:
	print("enter attack")
	player_motor.stop_horization()
	if get_weapon_state() != WeaponState.DRAWN:
		change_weapon_state()
	handle_pre_attack = false
	if !$AttackComboTimer.is_stopped():
		owner.attack_combo += 1
		$AttackComboTimer.stop()
	if owner.attack_combo > 4:
		owner.attack_combo = 1
	live_statemachine_playback.travel("AttackStateMachine")
	
func handle_input(_input_event: InputEvent) -> void:
	if _input_event.is_action_pressed("attack"):
		handle_pre_attack = true
		finished.emit(PLAYER_STATE.ATTACK)

	if _input_event.is_action_pressed("rolling"):
		finished.emit(PLAYER_STATE.ROLLING)

func _on_animation_finished(_anim_name: String) -> void:
	if _anim_name.begins_with("attack") && !handle_pre_attack:
		# attack animation finished and no preinput to continue attacking
		# start the combo timer
		$AttackComboTimer.start()
		finished.emit(PLAYER_STATE.IDLE)
	elif _anim_name == "attack4":
		finished.emit(PLAYER_STATE.IDLE)
	

func _on_attack_combo_timer_timeout() -> void:
	owner.attack_combo = 1
	
func update(_delta: float) -> void:
	pass

func can_jump() -> bool:
	return false
