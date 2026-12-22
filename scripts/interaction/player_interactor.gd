class_name PlayerInteractor
extends Node2D

signal current_interactable_changed(interactable: Interactable)

@export
var _player: Archie

var _current_interactable: Interactable:
	set(new_interactable):
		if _current_interactable != new_interactable:
			_current_interactable = new_interactable
			current_interactable_changed.emit(_current_interactable)

func _process(_delta: float) -> void:
	$RayCast.target_position = Vector2(16, 16) * _player.get_last_non_zero_direction()
	if not $RayCast.is_colliding():
		_current_interactable = null
		# TODO: Hide any UI
		return
	var collider = $RayCast.get_collider()
	if collider is Interactable:
		# TODO: Show UI
		_current_interactable = collider
		if not _current_interactable.require_confirmation:
			# TODO: Add a way to limit interaction calls
			_current_interactable.interact()
		
func _input(event: InputEvent) -> void:
	if event.is_action_pressed(&'player_interact') and _current_interactable != null:
		_current_interactable.interact()
