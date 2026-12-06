extends Room

var _t1_on: bool = false
var _t2_on: bool = false
var _t3_on: bool = false
var _t4_on: bool = false
var _t5_on: bool = false
var _t6_on: bool = false
var _t7_on: bool = false
var _t8_on: bool = false


func _on_t_1_torch_did_toggle(is_on: bool) -> void:
	_t1_on = is_on
	_check_clear_condition()

func _on_t_2_torch_did_toggle(is_on: bool) -> void:
	_t2_on = is_on
	_check_clear_condition()

func _on_t_3_torch_did_toggle(is_on: bool) -> void:
	_t3_on = is_on
	_check_clear_condition()

func _on_t_4_torch_did_toggle(is_on: bool) -> void:
	_t4_on = is_on
	_check_clear_condition()

func _on_t_5_torch_did_toggle(is_on: bool) -> void:
	_t5_on = is_on
	_check_clear_condition()

func _on_t_6_torch_did_toggle(is_on: bool) -> void:
	_t6_on = is_on
	_check_clear_condition()

func _on_t_7_torch_did_toggle(is_on: bool) -> void:
	_t7_on = is_on
	_check_clear_condition()

func _on_t_8_torch_did_toggle(is_on: bool) -> void:
	_t8_on = is_on
	_check_clear_condition()
	
func _check_clear_condition() -> void:
	if _t1_on and _t2_on and _t3_on and _t4_on and _t5_on and _t6_on and _t7_on and _t8_on:
		get_tile_layer(&'floor').set_cell(Vector2i(9, 1), 5, Vector2i(19, 16))
	else:
		get_tile_layer(&'floor').set_cell(Vector2i(9, 1), 4, Vector2i(12, 11))
