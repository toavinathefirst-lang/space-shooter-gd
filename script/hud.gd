extends Node


func _on_level_score_incremented(score) -> void:
	%scoreLabel.text = str(score)
