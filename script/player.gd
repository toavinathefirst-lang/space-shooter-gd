extends CharacterBody2D
var chiffre_a = 1
var chiffre_b = 4

func _ready() -> void:
	var resultat = chiffre_a+chiffre_b
	print(resultat)
