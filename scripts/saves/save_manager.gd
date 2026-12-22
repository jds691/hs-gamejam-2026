extends Node

const SAVE_PATH_FORMAT = "user://save%s.aaaa"

var _loaded_slot: int = -1

func init_data(slot: int) -> Error:
	var data = SaveData.new()
	_loaded_slot = slot
	return save_data_to_slot(data, slot)
	
func load_data(data: Dictionary) -> Error:
	var save_data = SaveData.from_json(data)
	RoomManager._room_flags = save_data.room_data
	return OK

func load_data_from_slot(slot: int) -> Error:
	var data = FileAccess.open(SAVE_PATH_FORMAT % slot, FileAccess.READ)
	if data == null:
		printerr("Failed to load data from slot '%s'. Reason: %s" % [slot, FileAccess.get_open_error()])
		return FileAccess.get_open_error()
	
	var json = JSON.new()
	var json_parse = json.parse(data.get_line())
	if json_parse == OK:
		var load_result = load_data(json.data)
		if load_result == OK:
			_loaded_slot = slot
			return OK
		else:
			return load_result
	else:
		printerr("Failed to parse save JSON for slot '%s'. Reason: %s" % [slot, json_parse])
		return json_parse
		
func save_loaded_slot() -> Error:
	var data = SaveData.new()
	data.room_data = RoomManager._room_flags
	return save_data_to_slot(data, _loaded_slot)
	
func save_data_to_slot(data: SaveData, slot: int) -> Error:
	DirAccess.make_dir_recursive_absolute("user://")
	var save_file = FileAccess.open(SAVE_PATH_FORMAT % slot, FileAccess.WRITE)
	if save_file == null:
		printerr("Failed to save data to slot '%s'. Reason: %s" % [slot, FileAccess.get_open_error()])
		return FileAccess.get_open_error()
	var stored = save_file.store_string(data.to_json())
	save_file.flush()
	if stored:
		print("Saved data to slot '%s'" % slot)
		return OK
	else:
		printerr("Failed to save data to slot '%s'" % slot)
		return Error.ERR_BUG

func clear_data(slot: int) -> Error:
	return DirAccess.remove_absolute(SAVE_PATH_FORMAT % slot)
