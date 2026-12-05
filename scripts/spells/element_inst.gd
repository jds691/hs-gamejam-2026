class_name ElementInstance
extends Area2D

enum SpawnReason {PLAYER, CHAIN_REACTION}

@export_enum("Fire:1", "Water:2", "Air:4", "Earth:8")
var element: int
var spawn_reason: SpawnReason
var strength: Vector2i

func _die() -> void:
	queue_free()
