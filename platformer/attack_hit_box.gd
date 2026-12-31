extends Area2D

class_name AttackHitBox

@export var damage: int = 0

var _hit_targets: Dictionary = {}

func _ready() -> void:
	body_entered.connect(_on_body_entered)

func begin_attack() -> void:
	_hit_targets.clear()

func _on_body_entered(body: Node2D) -> void:
	if body == owner:
		return
	var target_id: int = body.get_instance_id()
	if _hit_targets.has(target_id):
		return
	if body.has_method("hit"):
		_hit_targets[target_id] = true
		body.hit(damage)
