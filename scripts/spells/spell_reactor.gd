@abstract
class_name SpellReactor
extends Area2D

@export_flags("Fire", "Water", "Air", "Earth")
var _element_mask: int
@export_flags("Fire", "Water", "Air", "Earth")
var _reaction_mask: int
#@export_group("Trigger Conditions")
# Can be trigger by being spanwed on top
# Can be triggered by being pushed on to this reactor
#@export_flags("Player Spawned", "Knocked Over")
#var _earth_flags: int

func _ready() -> void:
	area_entered.connect(_handle_body)
	body_entered.connect(_handle_body)

signal element_did_react(element: Spell.Element, strength: Vector2i, source: ElementInstance)

func _process(delta: float) -> void:
	# TODO: Oh my god this is broken
	for area in get_overlapping_areas():
		_handle_body(area)

func _handle_body(body: Node2D) -> void:
	if _reaction_mask == 0 or not body.is_in_group(&"remnant"):
		return
		
	var element_instance = body as ElementInstance
	if not element_instance:
		return
		
	# Element isn't a part of this objects reactions
	if not _is_valid_reaction(element_instance.get_primary_element()):
		return
		
	# TODO: Handle base reactions e.g. tsunami
	
	element_did_react.emit(element_instance.get_primary_element(), element_instance.strength, element_instance)
		
func _is_valid_reaction(element: Spell.Element) -> bool:
	var element_is_in_mask = _reaction_mask & element
	if not element_is_in_mask:
		return false
		
	# Fire and earth cannot interact
	var valid = true
	
	if element == Spell.Element.EARTH and _element_mask & Spell.Element.FIRE:
		valid = false
	if element == Spell.Element.FIRE and _element_mask & Spell.Element.EARTH:
		valid = false
		
	return valid

# Fire R Water - Extinguish

# Water R Air - Tsunami
# Water R Fire - Ring of fire
# Water R Earth - Mud pit

# Wind R Fire
# Wind R Water

# Earth R Wind - Push earth blocks over
