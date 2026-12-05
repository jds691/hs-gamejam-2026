class_name ElementInstance
extends SpellReactor

enum SpawnReason {PLAYER, CHAIN_REACTION}

var spawn_reason: SpawnReason
var strength: Vector2i

func _die() -> void:
	queue_free()

func get_primary_element() -> Spell.Element:
	match _element_mask:
		Spell.Element.FIRE:
			return Spell.Element.FIRE
		Spell.Element.WATER:
			return Spell.Element.WATER
		Spell.Element.AIR:
			return Spell.Element.AIR
		Spell.Element.EARTH:
			return Spell.Element.EARTH
		_:
			assert(false)
			return Spell.Element.FIRE
			
