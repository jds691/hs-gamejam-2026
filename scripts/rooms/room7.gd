extends Room

const FLAGS_ALL_TORCHES: int = 255
const FLAGS_ALL_TORCHES_AND_HAS_KEY: int = 511

enum Flags {
	T1_ON = 1,
	T2_ON = 2,
	T3_ON = 4,
	T4_ON = 8,
	T5_ON = 16,
	T6_ON = 32,
	T7_ON = 64,
	T8_ON = 128,
	DID_COLLECT_KEY = 256
}

func _enter_tree() -> void:
	super()
	$T1.start_on = _flags & Flags.T1_ON
	$T2.start_on = _flags & Flags.T2_ON
	$T3.start_on = _flags & Flags.T3_ON
	$T4.start_on = _flags & Flags.T4_ON
	$T5.start_on = _flags & Flags.T5_ON
	$T6.start_on = _flags & Flags.T6_ON
	$T7.start_on = _flags & Flags.T7_ON
	$T8.start_on = _flags & Flags.T8_ON
	_check_clear_condition()

func _ready() -> void:
	super()
	if not (_flags & Flags.DID_COLLECT_KEY):
		var node = $BrokenKey.create_instance()
		node.picked_up.connect(_on_broken_key_picked_up)

func _on_t_1_torch_did_toggle(is_on: bool) -> void:
	if is_on:
		_flags |= Flags.T1_ON
	else:
		_flags ^= Flags.T1_ON
	RoomManager.update_flags_for_room(_room_id, _flags)
	_check_clear_condition()

func _on_t_2_torch_did_toggle(is_on: bool) -> void:
	if is_on:
		_flags |= Flags.T2_ON
	else:
		_flags ^= Flags.T2_ON
	RoomManager.update_flags_for_room(_room_id, _flags)
	_check_clear_condition()

func _on_t_3_torch_did_toggle(is_on: bool) -> void:
	if is_on:
		_flags |= Flags.T3_ON
	else:
		_flags ^= Flags.T3_ON
	RoomManager.update_flags_for_room(_room_id, _flags)
	_check_clear_condition()

func _on_t_4_torch_did_toggle(is_on: bool) -> void:
	if is_on:
		_flags |= Flags.T4_ON
	else:
		_flags ^= Flags.T4_ON
	RoomManager.update_flags_for_room(_room_id, _flags)
	_check_clear_condition()

func _on_t_5_torch_did_toggle(is_on: bool) -> void:
	if is_on:
		_flags |= Flags.T5_ON
	else:
		_flags ^= Flags.T5_ON
	RoomManager.update_flags_for_room(_room_id, _flags)
	_check_clear_condition()

func _on_t_6_torch_did_toggle(is_on: bool) -> void:
	if is_on:
		_flags |= Flags.T6_ON
	else:
		_flags ^= Flags.T6_ON
	RoomManager.update_flags_for_room(_room_id, _flags)
	_check_clear_condition()

func _on_t_7_torch_did_toggle(is_on: bool) -> void:
	if is_on:
		_flags |= Flags.T7_ON
	else:
		_flags ^= Flags.T7_ON
	RoomManager.update_flags_for_room(_room_id, _flags)
	_check_clear_condition()

func _on_t_8_torch_did_toggle(is_on: bool) -> void:
	if is_on:
		_flags |= Flags.T8_ON
	else:
		_flags ^= Flags.T8_ON
	RoomManager.update_flags_for_room(_room_id, _flags)
	_check_clear_condition()
	
func _on_broken_key_picked_up() -> void:
	_flags |= Flags.DID_COLLECT_KEY
	RoomManager.update_flags_for_room(_room_id, _flags)
	
func _check_clear_condition() -> void:
	# All torches with or without having collected the key
	if _flags == FLAGS_ALL_TORCHES or _flags == FLAGS_ALL_TORCHES_AND_HAS_KEY:
		get_tile_layer(&'floor').set_cell(Vector2i(9, 1), 5, Vector2i(19, 16))
		if $Jingle.is_inside_tree():
			$Jingle.play()
	else:
		get_tile_layer(&'floor').set_cell(Vector2i(9, 1), 4, Vector2i(12, 11))
		
func default_flags() -> int:
	return 255
	
func debug_flag_names() -> Array[String]:
	return [
		"Torch 1 ON",
		"Torch 2 ON",
		"Torch 3 ON",
		"Torch 4 ON",
		"Torch 5 ON",
		"Torch 6 ON",
		"Torch 7 ON",
		"Torch 8 ON",
		"Key Collected?"
	]
