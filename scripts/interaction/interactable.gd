@abstract
class_name Interactable
extends Area2D

@export
var require_confirmation: bool = true
@export
var interaction_prompt: String

func _init() -> void:
	monitoring = false
	
@abstract
func interact() -> void
