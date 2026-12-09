extends CharacterBody2D
var  speed:float = 0.0
const MAX_SPEED = 200.0
#var nombre : int = 20 #ici sa dit que nombre est de type int pour ainsi faciliter le code
var direction := Vector2.ZERO #le moteur ve deduire que le type il doit avoir dans directioon
                               #donc ici direction est un Vector2
var last_direction:=Vector2.ZERO
func _ready() -> void:
	pass
func _input(event: InputEvent) -> void:
	direction = Input.get_vector(
		"move_left","move_right","move_up","move_down"
	)#recuperer dans quel direction le joueur se pointe
	if direction != Vector2.ZERO:
		last_direction = direction
func _physics_process(delta: float) -> void:
	#move the ship
	if direction ==Vector2.ZERO:
		speed = lerp(speed,0.0,0.1)
	else:
		speed = lerp(speed,MAX_SPEED,0.1)
	
	velocity = last_direction*speed
	move_and_slide()
	#rotate the shipt
	var mouse_pos = get_global_mouse_position()
	var angle:=global_position.angle_to_point(mouse_pos)
	rotation=lerp_angle(rotation,angle,0.1)
