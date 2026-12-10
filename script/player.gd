extends CharacterBody2D
class_name  Player
@export var projectileScene :PackedScene
@onready var sprite_2d: Sprite2D = $Sprite2D

var  speed:float = 0.0
const MAX_SPEED = 200.0
const ACCEL_FACTOR := 0.1
const ROTATION_ACCEL_FACTOR := 0.1
#var nombre : int = 20 #ici sa dit que nombre est de type int pour ainsi faciliter le code
var direction := Vector2.ZERO #le moteur ve deduire que le type il doit avoir dans directioon
                               #donc ici direction est un Vector2

var last_direction:=Vector2.ZERO
signal  projectile_fired(projectile)

signal died
func _ready() -> void:
	pass
func _input(event: InputEvent) -> void:
	direction = Input.get_vector(
		"move_left","move_right","move_up","move_down"
	)#recuperer dans quel direction le joueur se pointe
	if direction != Vector2.ZERO:
		last_direction = direction
	fire_ball_input(event)
func fire_ball_input(event:InputEvent):
	if event.is_action_pressed("fire"):
		fire()
func fire():
	var projectile = projectileScene.instantiate()
	projectile.position = global_position
	projectile.rotation = global_rotation
	#position:par rapport au noued parant#position par rapport a l origini du monde
	#var projectile_factory = get_parent().get_node("projectileFactory")
	#ne pas faire sinon dependance forte
	#projectile_factory.add_child(projectile)
	projectile_fired.emit(projectile)
	
	
func _physics_process(delta: float) -> void:
	move()
	rotate_toward_mouse()
	keep_on_screen()
func keep_on_screen():
	var size := sprite_2d.get_rect().size *sprite_2d.global_scale.abs()
	var margin = Vector2.ONE*maxf(size.x,size.y)/2.0
	global_position = global_position.clamp(margin,get_viewport_rect().size-margin)
func move():
		#move the ship
		if direction ==Vector2.ZERO:
			speed = lerp(speed,0.0, ACCEL_FACTOR)
		else:
			speed = lerp(speed,MAX_SPEED, ACCEL_FACTOR)
	
		velocity = last_direction*speed
		move_and_slide()
func rotate_toward_mouse():
	var mouse_pos = get_global_mouse_position()
	var angle:=global_position.angle_to_point(mouse_pos)
	rotation=lerp_angle(rotation,angle, ROTATION_ACCEL_FACTOR)
func destroy():
	queue_free()
	died.emit()
