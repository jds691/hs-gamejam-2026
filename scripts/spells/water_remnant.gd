class_name WaterRemnant
extends ElementInstance

func _ready() -> void:
	element_did_react.connect(_handle_base_interactions)
	
func _handle_base_interactions(element: Spell.Element, _strength, source: ElementInstance) -> void:
	match element:
		Spell.Element.FIRE:
			# TODO: Access tiles around sprite
			pass
		Spell.Element.AIR:
			# TODO: Spawn a tsunami object
			pass
		Spell.Element.EARTH:
			# TODO: Spawn the mud puddle
			pass
		_:
			pass	
