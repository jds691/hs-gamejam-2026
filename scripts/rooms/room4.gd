extends Room


func _on_torch_torch_did_toggle(is_on: bool) -> void:
	var layer = get_tile_layer(&'floor')
	if is_on:
		layer.set_cell(Vector2i(2, 10), 0, Vector2i.ZERO)
		layer.set_cell(Vector2i(2, 11), 0, Vector2i.ZERO)
	else:
		layer.set_cell(Vector2i(2, 10), 3, Vector2i(2, 0))
		layer.set_cell(Vector2i(2, 11), 3, Vector2i(2, 0))
		
