extends Area2D

@export
var _entry_direction: Room.EntryDirection
@export_file("*.tscn")
var _target_scene: String

var entered = false

var CurrentScene = ""

func _on_body_entered(body: PhysicsBody2D):
	Room.current._enter_direction = _entry_direction
	get_tree().change_scene_to_file(_target_scene)

func _process(delta):
	if entered == true:
		CurrentScene = str(get_tree().current_scene)
		if CurrentScene == "Node2D2:<Node2D#43721426405>":
			Room.current._enter_direction = _entry_direction
			if Room.current._enter_direction == 0:
				get_tree().change_scene_to_file("res://scenes/Room2.tscn")
			if Room.current._enter_direction == 1:
				get_tree().change_scene_to_file("res://scenes/room 3 alex.tscn")
			if Room.current._enter_direction == 2:
				get_tree().change_scene_to_file("res://scenes/room3 but i had to scuff it.tscn")
			if Room.current._enter_direction == 3:
				get_tree().change_scene_to_file("res://scenes/Room1.tscn")
		
