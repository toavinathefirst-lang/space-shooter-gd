extends Node2D
var speed= 400
var direction := Vector2.RIGHT

func _physics_process(delta: float) -> void:
	var velocity =  direction*speed*delta
	global_position += velocity
	
