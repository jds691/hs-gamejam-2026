class_name Archie  
extends CharacterBody2D

# TODO: Spell "remnant" creation does not respect collision or walls

var _direction: Vector2 
var _last_non_zero_direction: Vector2
@export
var speed: float
@export
var Inv: Inventory 

# TODO: Make this possible to cycle between the full list
# of Spell resources
@export
var _temp_spell: Spell
@export_category("Spell Remnants")
@export_file("*.tscn")
var _fire_remnant: String
@export_file("*.tscn")
var _water_remnant: String
@export_file("*.tscn")
var _air_remnant: String
@export_file("*.tscn")
var _earth_remnant: String

func _input(event: InputEvent) -> void:
	_direction.x = Input.get_axis("player_move_left","player_move_right")
	_direction.y = Input.get_axis("player_move_up","player_move_down")
	
	if _direction.x != 0 or _direction.y != 0:
		_last_non_zero_direction = _direction
		
func _process(delta: float) -> void:
	if not Input.is_action_just_pressed(&'ui_accept'):
		return
	# A Cell ID is always returned even if it isn't filled in
	var local = %TileMapLayer.to_local(position)
	var cellID: Vector2i = %TileMapLayer.local_to_map(local)
	print("Cell ID: %s" % cellID)
	print("Cell POS: %s" % local)
	var offsetCell = cellID
	offsetCell.x += round(_last_non_zero_direction.x)
	offsetCell.y += round(_last_non_zero_direction.y)
	print("Offset: %s" % offsetCell)
	var remnant_prefab: Resource
	match _temp_spell.element:
		Spell.Element.FIRE:
			remnant_prefab = load(_fire_remnant)
		Spell.Element.WATER:
			remnant_prefab = load(_water_remnant)
		Spell.Element.EARTH:
			remnant_prefab = load(_earth_remnant)
		Spell.Element.AIR:
			remnant_prefab = load(_air_remnant)
	
	if _last_non_zero_direction.x != 0:
		var yIDs: Array[int] = []
		if _temp_spell.range.x % 2 == 0:
			yIDs = [offsetCell.y, offsetCell.y + 1]
		else:
			var maxY = (abs(_temp_spell.range.x) - 1) / 2
			yIDs.append(offsetCell.y)
			for i in range(maxY):
				yIDs.append(offsetCell.y + i + 1)
				yIDs.append(offsetCell.y - i - 1)
				
		for xOffset in range(_temp_spell.range.y):
			for yId in yIDs:
				var remnant = remnant_prefab.instantiate()
				
				get_tree().current_scene.add_child(remnant)
				remnant.spawn_reason = ElementInstance.SpawnReason.PLAYER
				remnant.strength = Vector2i(_last_non_zero_direction.x * _temp_spell.strength, 0)
				var coord = offsetCell
				coord.x = offsetCell.x + (xOffset * _last_non_zero_direction.x)
				coord.y = yId
				var localPos = %TileMapLayer.map_to_local(coord)
				var globalPos = %TileMapLayer.to_global(localPos)
				
				remnant.position = globalPos
	elif _last_non_zero_direction.y != 0:
		var xIDs: Array[int] = []
		if _temp_spell.range.x % 2 == 0:
			xIDs = [offsetCell.x, offsetCell.x + 1]
		else:
			var maxX = (abs(_temp_spell.range.x) - 1) / 2
			xIDs.append(offsetCell.x)
			for i in range(maxX):
				xIDs.append(offsetCell.x + i + 1)
				xIDs.append(offsetCell.x - i - 1)
		
		for yOffset in range(_temp_spell.range.y):
			for xId in xIDs:
				var remnant = remnant_prefab.instantiate()
				remnant.spawn_reason = ElementInstance.SpawnReason.PLAYER
				remnant.strength = Vector2i(0, _last_non_zero_direction.y * _temp_spell.strength)
				get_tree().current_scene.add_child(remnant)
				
				var coord = offsetCell
				coord.y = offsetCell.y + (yOffset * _last_non_zero_direction.y)
				coord.x = xId
				var localPos = %TileMapLayer.map_to_local(coord)
				var globalPos = %TileMapLayer.to_global(localPos)
				
				remnant.position = globalPos
	else:
		return
	
func _physics_process(delta: float) -> void:
	velocity.x = _direction.x * speed
	velocity.y = _direction.y * speed

	move_and_slide()
