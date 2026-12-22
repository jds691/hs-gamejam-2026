class_name RoomChangeTrigger
extends Area2D

@export
var _entry_direction: Room.EntryDirection
@export_file("*.tscn")
var _target_scene: String

func _ready() -> void:
	body_entered.connect(_on_body_entered)

func _on_body_entered(body: PhysicsBody2D):
	Room.current._enter_direction = _entry_direction
	get_tree().change_scene_to_file(_target_scene)
		
