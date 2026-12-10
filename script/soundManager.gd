@tool
extends AudioStreamPlayer
class_name SoundManager

enum SOUND {
	FIRE, START, DEATH, MENU,SELECT_MENU
}

@export var soundArray: Array[AudioStream]

@export_group("Volumes")
@export_range(0.0, 1.0, 0.01) var fire_volume := 0.3:
	set(value):
		fire_volume = value
		_preview(SOUND.FIRE)
@export_range(0.0, 1.0, 0.01) var start_volume := 0.5:
	set(value):
		start_volume = value
		_preview(SOUND.START)
@export_range(0.0, 1.0, 0.01) var death_volume := 0.5:
	set(value):
		death_volume = value
		_preview(SOUND.DEATH)
@export_range(0.0, 1.0, 0.01) var menu_volume := 0.4:
	set(value):
		menu_volume = value
		_preview(SOUND.MENU)
@export_range(0.0, 1.0, 0.01) var select_menu_volume := 0.5:
	set(value):
		select_menu_volume = value
		_preview(SOUND.SELECT_MENU)

func play_sound(sound: SOUND) -> void:
	var volumes = [fire_volume, start_volume, death_volume, menu_volume, select_menu_volume] 
	stream = soundArray[sound]
	volume_db = linear_to_db(volumes[sound])
	play()

func _preview(sound: SOUND) -> void:
	# seulement dans l'éditeur, et pas pendant le chargement de la scène
	if Engine.is_editor_hint() and is_node_ready() and sound < soundArray.size():
		play_sound(sound)
