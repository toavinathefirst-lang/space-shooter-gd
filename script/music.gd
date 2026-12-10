extends AudioStreamPlayer
class_name MusicManager

const BUS_NAME := "Musique"

@export var score_step := 40   
@export var step_increase := 5 
@export var max_level := 5  
@export var tempo_step := 0.06    
@export var max_tempo := 1.3

var _shift: AudioEffectPitchShift
var _filter: AudioEffectLowPassFilter
var _level := 0
@onready var _interval := score_step
@onready var _next_score := score_step
func _ready() -> void:
	var idx := AudioServer.get_bus_index(BUS_NAME)
	if idx == -1: 
		AudioServer.add_bus()
		idx = AudioServer.bus_count - 1
		AudioServer.set_bus_name(idx, BUS_NAME)
		AudioServer.add_bus_effect(idx, AudioEffectPitchShift.new())
		AudioServer.add_bus_effect(idx, AudioEffectLowPassFilter.new())
	bus = BUS_NAME
	_shift = AudioServer.get_bus_effect(idx, 0)
	_filter = AudioServer.get_bus_effect(idx, 1)
	_set_tempo(1.0)
	_filter.cutoff_hz = 3000.0

func set_score(score: int) -> void:
	if _level >= max_level or score < _next_score:
		return
	_level += 1
	_interval += step_increase
	_next_score += _interval

	var tempo := minf(1.0 + _level * tempo_step, max_tempo)
	var cutoff := minf(3000.0 + _level * 3000.0, 20000.0)

	var tween := create_tween().set_parallel()
	tween.tween_method(_set_tempo, pitch_scale, tempo, 2.0)
	tween.tween_property(_filter, "cutoff_hz", cutoff, 2.0)

func _set_tempo(tempo: float) -> void:
	pitch_scale = tempo               
	_shift.pitch_scale = 1.0 / tempo  
