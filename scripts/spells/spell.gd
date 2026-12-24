class_name Spell
extends Resource

enum Element {
	FIRE = 1, 
	WATER = 2,
	AIR = 4, 
	EARTH = 8
}

@export
var element: Element
@export
var strength: int = 2

@export
var icon: Texture2D

@export_group("Combat")
@export
var cooldown: float
@export
var damage: float
@export
var range: Vector2i
