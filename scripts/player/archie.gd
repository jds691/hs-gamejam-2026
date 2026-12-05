class_name Archie  
extends CharacterBody2D

var _direction: Vector2 
@export
var speed: float

func _input(event: InputEvent) -> void:
	_direction.x = Input.get_axis("player_move_left","player_move_right")
	_direction.y = Input.get_axis("player_move_up","player_move_down")
	
func  _physics_process(delta: float) -> void:
	velocity.x = _direction.x * speed
	velocity.y = _direction.y * speed

	move_and_slide()
