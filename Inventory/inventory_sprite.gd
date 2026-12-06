extends Sprite2D

var is_open = false

func _ready ():
	close ()

# Called when the node enters the scene tree for the first time.
func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		if get_rect().has_point(to_local(event.position)):
			if is_open:
				close ()
			else:
				open ()

func open ():
	self.visible = true
	is_open = true

func close():
	visible = false
	is_open = false
