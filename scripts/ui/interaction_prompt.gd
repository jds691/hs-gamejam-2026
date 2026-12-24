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
	
func _input(event: InputEvent) -> void:
	# TODO: Doesn't handle magic mouse scroll wheel correctly
	if event.device == InputEvent.DEVICE_ID_KEYBOARD or event.device == InputEvent.DEVICE_ID_MOUSE:
		$Key.text = "<F>"
	else:
		# TODO: Change per device type as needed
		$Key.text = "<B>"
