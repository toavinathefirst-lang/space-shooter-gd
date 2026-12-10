extends Node2D
class_name Level
@export var asteroidScene:PackedScene
@export var spawn_cercle_radius:float = 350.0
@export var asteroid_direction_variance = 45.0

@onready var border_rect = %borderRect
@onready var asteroids_list: Node2D = %asteroidsList
@onready var spawn_timer: Timer = $asteroidsList/spawnTimer
@onready var hud: HUD = $hud
@onready var player: Player = $player
@onready var music: MusicManager = $music
@onready var son: SoundManager = $son


var gameOver = false

@onready var screen_size: Vector2 = get_viewport_rect().size
var  MIN_SPEED_TIMER = 0.1
const MAX_SPEED_TIMER = 1.8
"""
var screen_width_setting = ProjectSettings.get_setting("display/window/size/viewport_width")
var screen_height_setting = ProjectSettings.get_setting("display/window/size/viewport_height")

var screen_size = Vector2(screen_width_setting,screen_height_setting)
"""

"""
onready c est l equivalent de 
var border_rect
func _ready() :
	border_rect = %borderRect
"""
var score 
var retrying = false

func _on_retry_requested() -> void:
	if retrying: # évite les doubles clics
		return
	retrying = true
	son.play_sound(son.SOUND.SELECT_MENU)
	await son.finished
	get_tree().reload_current_scene()
func _on_player_died() -> void:
	gameOver = true
	spawn_timer.stop() # arrête le score et les nouveaux astéroïdes
	hud.show_game_over()
	music.stop()
	son.play_sound(son.SOUND.DEATH)
	await son.finished
	son.play_sound(son.SOUND.MENU)
	await son.finished
	if not retrying:
		son.play_sound(son.SOUND.MENU)
func _on_player_projectile_fired(_projectile) -> void:
	son.play_sound(son.SOUND.FIRE)
func _ready() -> void:
	score=0
	spawn_timer.wait_time = MAX_SPEED_TIMER
	player.projectile_fired.connect(_on_player_projectile_fired)
	son.play_sound(son.SOUND.START)
	music.play()
	music.stream.loop =false
	player.died.connect(_on_player_died)
	hud.retry_requested.connect(_on_retry_requested)
func spawn_asteroid_on_border():
	var screen_senter = screen_size/2.0
	var angle = deg_to_rad(randf_range(0.0,360.0))
	var dir_to_point= Vector2.RIGHT.rotated(angle)
	var point = screen_senter + dir_to_point*spawn_cercle_radius
	
	var topLeft  = border_rect.global_position
	var bottom_right = border_rect.global_position + border_rect.size
	point = point.clamp(topLeft,bottom_right)
		
	var dir_to_center = point.direction_to(screen_senter)
	
	var dir_rotation = randfn(0.0,deg_to_rad(asteroid_direction_variance))
	var asteroid_dir = dir_to_center.rotated(dir_rotation)
	var asteroid_size = randi_range(0,Asteroid.SIZE.size()-1)
	spawnAsteroid(point,asteroid_dir,asteroid_size)
func spawnAsteroid(pos:Vector2,dir:Vector2,size:Asteroid.SIZE):
	var asteroid_instance = asteroidScene.instantiate()
	asteroids_list.add_child.call_deferred(asteroid_instance)
	"""
	E 0:00:11:663   level.gd:50 @ spawnAsteroid(): Can't change this state while flushing queries. Use call_deferred() or set_deferred() to change monitoring state instead.
  <Erreur C++>  Condition "area->get_space() && flushing_queries" is true.
  <Source C++>  modules/godot_physics_2d/godot_physics_server_2d.cpp:355 @ area_set_shape_disabled()
  <Pile des appels>level.gd:50 @ spawnAsteroid()
                level.gd:69 @ on_asteroid_destroyed()
                asteroide.gd:45 @ destroy()
                projectile.gd:13 @ _on_area_entered()

	"""
	asteroid_instance.position =pos
	asteroid_instance.direction = dir
	asteroid_instance.size = size
	
	asteroid_instance.destroyed.connect(
		on_asteroid_destroyed.bind(asteroid_instance))
#func _input(event: InputEvent) -> void:
#	if event.is_action_pressed("ui_accept"):
#		spawnAsteroid()

func on_asteroid_destroyed(asteroid:Asteroid):
	if asteroid.size >0:
		var nb_spawn  = randf_range(2,3)
		for i in range(nb_spawn):
			var rot_deg =90.0 + randfn(0.0,deg_to_rad(asteroid_direction_variance))
			var random_sign = [-1,1].pick_random()
			var rot = deg_to_rad(rot_deg*random_sign)
			var direction_explode = asteroid.direction.rotated(rot)
			spawnAsteroid(asteroid.global_position,
			direction_explode,asteroid.size-1)

func _on_spawn_timer_timeout() -> void:
	if gameOver:
		return
	hud.update_score(score)
	spawn_asteroid_on_border()
	score += 1
	if score % 10 == 0:
		spawn_timer.wait_time = maxf(spawn_timer.wait_time - 0.2, MIN_SPEED_TIMER)
	music.set_score(score)
	
