class_name Torch
extends SpellReactor

@export
var start_on: bool = false

@export
var sprite: Sprite2D
@export
var on_sprite: Texture2D
@export
var off_sprite: Texture2D

signal torch_did_toggle(is_on: bool)

func _ready() -> void:
	super()
	_set_torch(start_on)
		
	element_did_react.connect(_handle_torch_toggle)

func _set_torch(on: bool) -> void:
	if on:
		sprite.texture = on_sprite
		_element_mask = Spell.Element.FIRE
		_reaction_mask = Spell.Element.WATER
	else:
		sprite.texture = off_sprite
		_element_mask = 0
		_reaction_mask = Spell.Element.FIRE
		
	torch_did_toggle.emit(on)
	
func _handle_torch_toggle(element: Spell.Element, strength: Vector2i, source: Node2D) -> void:
	match element:
		Spell.Element.WATER:
			_set_torch(false)
			source.queue_free()
		Spell.Element.FIRE:
			_set_torch(true)
			source.queue_free()
