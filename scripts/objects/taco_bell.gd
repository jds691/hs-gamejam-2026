class_name TacoBell
extends SpellReactor

@export
var audio: AudioStreamPlayer

func _ready() -> void:
	element_did_react.connect(BONG)
	
func BONG(_q, _w, source: Node2D) -> void:
	source.queue_free()
	audio.play(0)
