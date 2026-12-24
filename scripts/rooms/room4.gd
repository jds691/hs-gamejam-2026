class_name Room4
extends Room

enum Flags{BRIDGE_ACTIVE = 1}

@onready
var _jingle_audio: AudioStreamPlayer = $Jingle

func _enter_tree() -> void:
	super()
	if _flags & Flags.BRIDGE_ACTIVE:
		set_bridge_complete(true)
		$Torch.start_on = true
		
func set_bridge_complete(complete: bool) -> void:
	var layer = get_tile_layer(&'floor')
	if complete:
		layer.set_cell(Vector2i(2, 10), 0, Vector2i.ZERO)
		layer.set_cell(Vector2i(2, 11), 0, Vector2i.ZERO)
	else:
		layer.set_cell(Vector2i(2, 10), 3, Vector2i(2, 0))
		layer.set_cell(Vector2i(2, 11), 3, Vector2i(2, 0))

func _on_torch_torch_did_toggle(is_on: bool) -> void:
	if is_on:
		_jingle_audio.play()
		_flags |= Flags.BRIDGE_ACTIVE
	elif _flags & Flags.BRIDGE_ACTIVE:
			_flags ^= Flags.BRIDGE_ACTIVE
	set_bridge_complete(is_on)
	RoomManager.update_flags_for_room(_room_id, _flags)
		
func default_flags() -> int:
	return 0
	
func debug_flag_names() -> Array[String]:
	return [
		"Bridge Active?"
	]
