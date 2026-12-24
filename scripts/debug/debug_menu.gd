class_name DebugMenu
extends Node

@export
var _room_flags_item_list: ItemList

var _room_flags: int = 0:
	set(new_flags):
		_room_flags = new_flags
		$'PanelContainer/Root/Current flags'.text = "Current: %s" % new_flags

static var _flags_index_to_number_map: Array[int] = [
	1,
	2,
	4,
	8,
	16,
	32,
	64,
	128,
	256,
	512,
	1024
]

func _enter_tree() -> void:
	if not OS.is_debug_build():
		queue_free()
		
func _ready() -> void:
	self.visible = false
	
func _input(event: InputEvent) -> void:
	if event is InputEventKey:
		if not event.echo and event.pressed and event.keycode == Key.KEY_F3:
			if self.visible:
				hide_menu()
			else:
				show_menu()
	
func show_menu() -> void:
	$PanelContainer/Root/Scene.text = "Scene: %s" % get_tree().current_scene.scene_file_path
	$PanelContainer/Root/ID.text = "ID: %s" % Room.current._room_id
	_setup_room_flags()
	self.visible = true
	
func hide_menu() -> void:
	self.visible = false
	
#region Room Settings
func _setup_room_flags() -> void:
	_room_flags_item_list.clear()
	var current_room: Room = Room.current
	var flag_names = current_room.debug_flag_names()
	
	for flag_name in flag_names:
		var index = _room_flags_item_list.add_item(flag_name, null, true)
		if current_room._flags & _flags_index_to_number_map[index]:
			_room_flags_item_list.select(index, false)
			
	_room_flags = current_room._flags

func _on_reset_flags_pressed() -> void:
	_setup_room_flags()
		
func _on_room_flags_selection_changed(index: int, selected: bool) -> void:
	if selected:
		_room_flags += _flags_index_to_number_map[index]
	else:
		_room_flags -= _flags_index_to_number_map[index]
		
func _on_reload_flags_pressed() -> void:
	RoomManager.update_flags_for_room(Room.current._room_id, _room_flags)
	get_tree().change_scene_to_file(get_tree().current_scene.scene_file_path)
#endregion
