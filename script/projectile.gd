extends Node2D
var speed= 400
@onready var  direction := Vector2.RIGHT.rotated(rotation)

func _physics_process(delta: float) -> void:
	var velocity =  direction*speed*delta
	global_position += velocity
	
