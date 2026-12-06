class_name FireRemnant
extends ElementInstance

func _ready() -> void:
	element_did_react.connect(_handle_water)
	
func _handle_water(_element, _strength, source: ElementInstance) -> void:
	# TODO: Play a sound for evaporation?
	source.queue_free()
	queue_free()
	


func _on_timer_timeout() -> void:
	_die()
