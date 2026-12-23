class_name InteractionPrompt
extends Control

func _ready() -> void:
	self.visible = false

func display(prompt: String, location: Vector2) -> void:
	$Prompt.text = prompt
	self.global_position = location - (self.size / 2)
	self.visible = true
	
func remove() -> void:
	self.visible = false
