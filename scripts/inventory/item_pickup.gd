@tool
class_name ItemPickup
extends Interactable

signal picked_up

@export
var item: InvItem:
	set(new_resource):
		if item != null:
			item.changed.disconnect(_handle_editor_item_properties_changed)
		item = new_resource
		if item != null:
			item.changed.connect(_handle_editor_item_properties_changed)
		_handle_editor_item_properties_changed()

@export
var quantity: int

func interact() -> void:
	# TODO: Replace with something robust and persistent
	Archie.current.Inv.items.append(item)
	picked_up.emit()
	queue_free()

func _ready() -> void:
	if not Engine.is_editor_hint() and item != null and item.texture != null:
		$Sprite2D.texture = item.texture

func _get_configuration_warnings() -> PackedStringArray:
	var array: PackedStringArray = PackedStringArray([])
	
	if item == null:
		array.append("An InvItem must be set for the pickup to work.")
	elif item.texture == null:
		array.append("The InvItem needs a texture or else the placeholder texture will be displayed.")
	
	return array
	
func _handle_editor_item_properties_changed() -> void:
	if item == null:
		_set_placeholder_sprite()
		update_configuration_warnings()
		return
		
	if item.texture != null:
		$Sprite2D.texture = item.texture
	else:
		_set_placeholder_sprite()
	
	update_configuration_warnings()
	
func _set_placeholder_sprite() -> void:
	var placeholder = PlaceholderTexture2D.new()
	placeholder.size = Vector2(16, 16)
	$Sprite2D.texture = placeholder
