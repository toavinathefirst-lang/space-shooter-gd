@tool 
extends Area2D
var direction :=Vector2.RIGHT

enum SIZE {
	SMALL,MEDIUM,BIG
} #c est une structure de donnée ou on associe un nom a une valeur

@export var speed = 200.0
@export var torque = 50.0
@export var size :SIZE = SIZE.BIG
@export var asteroidSizeArray:Array[AsteroidSize]

func _physics_process(delta: float) -> void:
	var velocity = direction*speed*delta
	global_position+=velocity
	
	rotation_degrees +=torque*delta
func _on_body_entered(body: Node2D) -> void:
	if body is Player :
		body.destroy()
