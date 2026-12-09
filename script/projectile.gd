extends Node2D
var speed= 400
var direction := Vector2.ZERO

func _physics_process(delta: float) -> void:
	var velocity =  direction*speed
	global_position += velocity
