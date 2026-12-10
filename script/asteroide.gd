@tool 
extends Area2D
class_name Asteroid
var direction :=Vector2.RIGHT

enum SIZE {
	SMALL,MEDIUM,BIG,
} #c est une structure de donnée ou on associe un nom a une valeur
@onready var sprite: Sprite2D = $Sprite2D
@onready var collision_shape: CollisionShape2D = $CollisionShape2D

@export var speed = 200.0
@export var torque = 50.0
@export var size :SIZE = SIZE.BIG:
	set(value):
		if value != size:
			size=value
			size_changed.emit()
@export var asteroidSizeArray:Array[AsteroidSize]

signal size_changed
signal destroyed
func update_size():
	#if not size in range(asteroidSizeArray.size()):
	#	push_error("The given size", str(size)," is not a valid size index ")
	assert(size < asteroidSizeArray.size(),
	"The given size %d is not a valid size index" % size)
	var asteroid_size = asteroidSizeArray[size]
	sprite.texture = asteroid_size.texture
	collision_shape.shape = asteroid_size.colShape
func _ready() -> void:
	if Engine.is_editor_hint():
		set_physics_process(false)
	size_changed.connect(update_size)
	update_size()
func _physics_process(delta: float) -> void:
	var velocity = direction*speed*delta
	global_position+=velocity
	
	rotation_degrees +=torque*delta
func _on_body_entered(body: Node2D) -> void:
	if body is Player :
		body.destroy()
		
func destroy():
	destroyed.emit()
	queue_free()
