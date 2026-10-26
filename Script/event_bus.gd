# Questo file gestisce la logica del gioco che "salta" tra scene
extends Node

# Quando si fa un punto
signal Score
# Variabile che contiene il punteggio
var current_score: int = 0
# Quando si muore
signal Death

func _ready() -> void:
	Score.connect(_on_score)
	Death.connect(_on_death)

# Agiorna la score
func _on_score():
	current_score += 1

# Resetta la score 
func _on_death():
	current_score = 0
