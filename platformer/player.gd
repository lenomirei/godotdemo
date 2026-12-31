extends CharacterBody2D

class_name Player

const SPEED = 300.0
const JUMP_VELOCITY = -400.0
@export var hp: int
@export var max_hp: int

signal health_changed(old_hp: int, hp: int)

enum WeaponState { HOLSTERED, DRAWN }
var weapon_state: WeaponState = WeaponState.HOLSTERED
var facing_left = false
var was_on_floor = false
#var state: State = State.IDLE
var action_lock = false
var attack_combo = 1

signal player_died
	
func on_hit(damage: int) -> void:
	health_changed.emit(hp, hp - 1)
	hp -= 1
	if hp <= 0:
		get_node(^"StateMachine").handle_command(PlayerState.PlayerStateMachineCommand.DIE)
	else:
		get_node(^"StateMachine").handle_command(PlayerState.PlayerStateMachineCommand.HIT)

func handle_die_callback() -> void:
	player_died.emit()
