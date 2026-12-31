extends "res://state_machine/state_machine.gd"

var PLAYER_STATE: Dictionary = preload("res://player/player_state.gd").PLAYER_STATE

@onready var player_motor: PlayerMotor = owner.get_node(^"PlayerMotor")
@onready var idle: Node = $Idle
@onready var walk: Node = $Walk
@onready var jump: Node = $Jump
@onready var fall: Node = $Fall
@onready var attack: Node = $Attack
@onready var rolling: Node = $Rolling
@onready var landing: Node = $Landing
@onready var laddering: Node = $Laddering
@onready var crouch_in: Node = $CrouchIn
@onready var crouch_idle: Node = $CrouchIdle
@onready var crouch_walk: Node = $CrouchWalk
@onready var hit: Node = $Hit
@onready var die: Node = $Die

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	states_map = {
		PLAYER_STATE.IDLE: idle,
		PLAYER_STATE.WALK: walk,
		PLAYER_STATE.JUMP: jump,
		PLAYER_STATE.FALL: fall,
		PLAYER_STATE.ATTACK: attack,
		PLAYER_STATE.ROLLING: rolling,
		PLAYER_STATE.LANDING: landing,
		PLAYER_STATE.LADDERING: laddering,
		PLAYER_STATE.CROUCHIN: crouch_in,
		PLAYER_STATE.CROUCHIDLE: crouch_idle,
		PLAYER_STATE.CROUCHWALK: crouch_walk,
		PLAYER_STATE.HIT: hit,
		PLAYER_STATE.DIE: die,
	}

func _change_state(next_state_name: StringName) -> void:
	if not _active:
		return
		
	#if next_state_name == "jump" and current_state.name == "walk":
		#jumping.init()
	
	super._change_state(next_state_name)

func _physics_process(delta: float) -> void:
	super._physics_process(delta)
	if current_state != null and current_state.uses_gravity():
		player_motor.apply_gravity(delta)
	owner.move_and_slide() # This could also be delegated to each state.

func handle_command(command: PlayerState.PlayerStateMachineCommand) -> void:
	match command:
		PlayerState.PlayerStateMachineCommand.HIT:
			current_state.finished.emit(PLAYER_STATE.HIT)
		PlayerState.PlayerStateMachineCommand.DIE:	
			current_state.finished.emit(PLAYER_STATE.DIE)
			
func _on_animation_tree_animation_finished(anim_name: StringName) -> void:
	if not _active:
		return
	
	current_state._on_animation_finished(anim_name)
