class_name SaveData
extends Resource

var room_data: Dictionary[StringName, int] = {}

static func from_json(json: Dictionary) -> SaveData:
	var data: SaveData = SaveData.new()
	var flags: Dictionary[StringName, int] = json.get("DUNGEON_FLAGS")
	data.room_data = flags
	return data

func to_json() -> String:
	var data = {
		"DUNGEON_FLAGS": room_data,
	}
	return JSON.stringify(data)
