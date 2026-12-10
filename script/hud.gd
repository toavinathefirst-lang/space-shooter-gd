class_name HUD
extends CanvasLayer
@onready var game_over_container: VBoxContainer = $Control/CenterContainer/GameOverContainer
var pressed = false
signal retry_requested
func retry_button_pressed():
	retry_requested.emit()
func update_score(score: int) -> void:
	%scoreLabel.text = str(score)

func _ready() -> void:
	game_over_container.hide()

func show_game_over() -> void:
	game_over_container.show()
