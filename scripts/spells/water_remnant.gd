class_name WaterRemnant
extends ElementInstance

func _ready() -> void:
	element_did_react.connect(_handle_base_interactions)
	
func _handle_base_interactions(element: Spell.Element, _strength, source: ElementInstance) -> void:
	match element:
		Spell.Element.FIRE:
			var tile_for_instance: Vector2i = Room.current.get_cell_id_closest_to_node(&'floor', self)
			var floor: TileMapLayer = Room.current.get_tile_layer(&'floor')
			var surrounding_cells: Array[Vector2i] = [
				tile_for_instance + Vector2i.UP,
				tile_for_instance + Vector2i.DOWN,
				tile_for_instance + Vector2i.LEFT,
				tile_for_instance + Vector2i.RIGHT,
				
				tile_for_instance + Vector2i(-1, -1),
				tile_for_instance + Vector2i(1, 1),
				tile_for_instance + Vector2i(1, -1),
				tile_for_instance + Vector2i(-1, 1),
				
				tile_for_instance
			]
			
			for cell in surrounding_cells:
				Room.current.spawn_remnant(&'floor', cell, Spell.Element.FIRE, ElementInstance.SpawnReason.CHAIN_REACTION)
		Spell.Element.AIR:
			# TODO: Spawn a tsunami object
			pass
		Spell.Element.EARTH:
			var tile_for_instance: Vector2i = Room.current.get_cell_id_closest_to_node(&'floor', self)
			Room.current.spawn_reaction(&'floor', tile_for_instance, Room.ElementReaction.MUD)
		_:
			pass	


func _on_timer_timeout() -> void:
	_die()
