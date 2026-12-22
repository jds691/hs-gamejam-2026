extends Node

var _room_flags: Dictionary[StringName, int]

func has_flags_for_room(room_id: StringName) -> bool:
	return _room_flags.has(room_id)

func update_flags_for_room(room_id: StringName, flags: int) -> void:
	_room_flags.set(room_id, flags)

func get_flags_for_room(room_id: StringName) -> int:
	return _room_flags.get(room_id)
