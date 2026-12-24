class_name HUD
extends Node

var _player: Archie

@export
var spell_icon: TextureRect

func _ready() -> void:
	_player = Archie.current
	_player.interactor.current_interactable_changed.connect(_on_player_current_interaction_changed)
	_player.active_spell_changed.connect(_on_player_current_spell_changed)
	
func _on_player_current_interaction_changed(interaction: Interactable) -> void:
	if interaction == null or not interaction.require_confirmation:
		$InteractionPrompt.remove()
		return
	
	$InteractionPrompt.display(interaction.interaction_prompt, interaction.get_global_transform_with_canvas().origin)
	
func _on_player_current_spell_changed(spell: Spell) -> void:
	spell_icon.texture = spell.icon
