class_name ElementToggle
extends SpellReactor

signal switch_switched

@export
var sprite: Sprite2D
@export
var modulation: Color
var _did_trigger: bool = false

func _ready() -> void:
	super()
	element_did_react.connect(_handle_toggle)

func _handle_toggle(_i, _g, source: ElementInstance) -> void:
	if _did_trigger:
		return
		
	_did_trigger = true
	source.queue_free()
	sprite.self_modulate = modulation
	switch_switched.emit()
