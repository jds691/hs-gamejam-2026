@tool
class_name InvItem
extends Resource

@export var name: String = "":
	set(new_name):
		if name != new_name:
			name = new_name
			emit_changed()
@export var texture: Texture2D:
	set(new_texture):
		if texture != new_texture:
			texture = new_texture
			emit_changed()
