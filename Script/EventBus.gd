# Questo file permette di creare segnali che "viaggiano" tra scene
extends Node

# Quando si fa un punto
signal _Score
var current_score: int = 0
# Quando si muore
signal _Death

func _ready() -> void:
	_Score.connect(_on_score)
	_Death.connect(_on_death)

func _on_score():
	current_score += 1
	
func _on_death():
	current_score = 0
