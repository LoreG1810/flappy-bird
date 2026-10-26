# Questo file gestisce la logica del gioco che "salta" tra scene
extends Node

# Quando si fa un punto
signal Score
# Variabile che contiene il punteggio
var current_score: int = 0
# Quando si muore
signal Death
# Se il gioco è partito
var Play: bool = true
# Se il personaggio è morto
var is_Dead: bool = false

func _ready() -> void:
	Score.connect(_on_score)
	Death.connect(_on_death)

func _process(_delta: float) -> void:
	
	if not Play and is_Dead and Input.is_action_just_pressed("Salta"):
		_restart_game()

# Agiorna la score
func _on_score():
	current_score += 1

# Resetta la score 
func _on_death():
	Play = false
	is_Dead = true

func _restart_game() -> void:
	current_score = 0
	Play = true
	is_Dead = false
	get_tree().call_deferred("change_scene_to_file", "res://Scene/game.tscn")
