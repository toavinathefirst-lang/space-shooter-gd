class_name HUD
extends CanvasLayer
@onready var game_over_container: VBoxContainer = $Control/CenterContainer/GameOverContainer
var pressed = false
func retry_button_pressed():
	get_tree().reload_current_scene()
func update_score(score: int) -> void:
	%scoreLabel.text = str(score)

func _ready() -> void:
	game_over_container.hide()

func show_game_over() -> void:
	game_over_container.show()
