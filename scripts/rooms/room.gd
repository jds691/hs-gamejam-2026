class_name Room
extends Node2D

static var current: Room

enum ElementReaction {MUD}

@export
var _tile_layers: Dictionary[StringName, TileMapLayer]
var _elemental_remnants: Dictionary[int, Resource]
var _reactions: Dictionary[ElementReaction, Resource]

func _init() -> void:
	_elemental_remnants = {
		Spell.Element.FIRE: load('res://objects/spells/fire_remnant.tscn'),
		Spell.Element.WATER: load('res://objects/spells/water_remnant.tscn'),
		Spell.Element.AIR: load('res://objects/spells/air_remnant.tscn'),
		Spell.Element.EARTH: load('res://objects/spells/earth_remnant.tscn')
	}
	
	_reactions = {
		ElementReaction.MUD: load('res://objects/spells/mixes/mud.tscn')
	}

func _enter_tree() -> void:
	Room.current = self

func get_tile_layer(name: StringName) -> TileMapLayer:
	return _tile_layers.get(name)
	
func get_cell_id_closest_to_node(layer_name: StringName, node: Node2D) -> Vector2i:
	var layer = get_tile_layer(layer_name)
	
	var localPos = layer.to_local(node.position)
	var cell = layer.local_to_map(localPos)
	return cell
	
func spawn_remnant(relative_layer: StringName, position: Vector2i, element: Spell.Element, reason: ElementInstance.SpawnReason) -> ElementInstance:
	var instance: ElementInstance = _elemental_remnants.get(element).instantiate()
	instance.spawn_reason = reason
	# TODO: Add strength if needed
	instance.strength = Vector2i.ZERO
	
	var layer = get_tile_layer(relative_layer)
	var localCellPos = layer.map_to_local(position)
	var globalPosition = layer.to_global(localCellPos)
	instance.position = globalPosition
	add_child(instance)
	return instance
	
func spawn_reaction(relative_layer: StringName, position: Vector2i, reaction: ElementReaction) -> Node2D:
	var instance: Node2D = _reactions.get(reaction).instantiate()
	
	var layer = get_tile_layer(relative_layer)
	var localCellPos = layer.map_to_local(position)
	var globalPosition = layer.to_global(localCellPos)
	instance.position = globalPosition
	add_child(instance)
	return instance
