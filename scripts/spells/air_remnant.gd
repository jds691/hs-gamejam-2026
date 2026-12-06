class_name AirRemnant
extends ElementInstance

func _ready() -> void:
	element_did_react.connect(_handle_base_interactions)
	
func _handle_base_interactions(element: Spell.Element, _strength, source: ElementInstance) -> void:
	match element:
		Spell.Element.FIRE:
			# TODO: Handle fire spread
			# Strength should??? already work
			pass


func _on_timer_timeout() -> void:
	_die()
