extends Room

var _t1_on: bool = false
var _t2_on: bool = false
var _t3_on: bool = false
var _t4_on: bool = false
var _t5_on: bool = false
var _t6_on: bool = false
var _t7_on: bool = false
var _t8_on: bool = false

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
	if _flags & Flags.T1_ON:
		$T1.start_on = true
	if _flags & Flags.T2_ON:
		$T2.start_on = true
	if _flags & Flags.T3_ON:
		$T3.start_on = true
	if _flags & Flags.T4_ON:
		$T4.start_on = true
	if _flags & Flags.T5_ON:
		$T5.start_on = true
	if _flags & Flags.T6_ON:
		$T6.start_on = true
	if _flags & Flags.T7_ON:
		$T7.start_on = true
	if _flags & Flags.T8_ON:
		$T8.start_on = true
	if not (_flags & Flags.DID_COLLECT_KEY):
		# TODO: Spawn key
		pass
	_check_clear_condition()

func _on_t_1_torch_did_toggle(is_on: bool) -> void:
	_t1_on = is_on
	_flags |= Flags.T1_ON
	RoomManager.update_flags_for_room(_room_id, _flags)
	_check_clear_condition()

func _on_t_2_torch_did_toggle(is_on: bool) -> void:
	_t2_on = is_on
	_flags |= Flags.T2_ON
	RoomManager.update_flags_for_room(_room_id, _flags)
	_check_clear_condition()

func _on_t_3_torch_did_toggle(is_on: bool) -> void:
	_t3_on = is_on
	_flags |= Flags.T3_ON
	RoomManager.update_flags_for_room(_room_id, _flags)
	_check_clear_condition()

func _on_t_4_torch_did_toggle(is_on: bool) -> void:
	_t4_on = is_on
	_flags |= Flags.T4_ON
	RoomManager.update_flags_for_room(_room_id, _flags)
	_check_clear_condition()

func _on_t_5_torch_did_toggle(is_on: bool) -> void:
	_t5_on = is_on
	_flags |= Flags.T5_ON
	RoomManager.update_flags_for_room(_room_id, _flags)
	_check_clear_condition()

func _on_t_6_torch_did_toggle(is_on: bool) -> void:
	_t6_on = is_on
	_flags |= Flags.T6_ON
	RoomManager.update_flags_for_room(_room_id, _flags)
	_check_clear_condition()

func _on_t_7_torch_did_toggle(is_on: bool) -> void:
	_t7_on = is_on
	_flags |= Flags.T7_ON
	RoomManager.update_flags_for_room(_room_id, _flags)
	_check_clear_condition()

func _on_t_8_torch_did_toggle(is_on: bool) -> void:
	_t8_on = is_on
	_flags |= Flags.T8_ON
	RoomManager.update_flags_for_room(_room_id, _flags)
	_check_clear_condition()
	
# TODO: Add jingle
func _check_clear_condition() -> void:
	if _t1_on and _t2_on and _t3_on and _t4_on and _t5_on and _t6_on and _t7_on and _t8_on:
		get_tile_layer(&'floor').set_cell(Vector2i(9, 1), 5, Vector2i(19, 16))
	else:
		get_tile_layer(&'floor').set_cell(Vector2i(9, 1), 4, Vector2i(12, 11))
		
func default_flags() -> int:
	return 28
