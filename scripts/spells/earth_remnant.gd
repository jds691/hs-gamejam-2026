class_name EarthRemnant
extends ElementInstance

func _ready() -> void:
	element_did_react.connect(_handle_movement)
	
func _handle_movement(_element, strength: Vector2i, source: ElementInstance) -> void:
	var cellId = Room.current.get_cell_id_closest_to_node(&'floor', self)
	var changedId = cellId + strength
	var layer = Room.current.get_tile_layer(&'floor')
	var localPos = layer.map_to_local(changedId)
	position = layer.to_global(localPos)
	source.queue_free()
