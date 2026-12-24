# Questo file gestisce la logica del gioco che "salta" tra scene
extends Node

# Quando si fa un punto
signal Score
# Variabile che contiene il punteggio
var current_score: int = 0
# Quando il player muore
signal Death
# qunado un AI muore
signal AI_Death(bird)
# Se il personaggio è morto
var is_Dead: bool = false
# Se può saltare
var Play: bool = true
# Da il colore del personaggio
var colore: Color = "#5fcde4"

func _ready() -> void:
	# Funziona sempre
	process_mode = Node.PROCESS_MODE_ALWAYS
	# Connette i segnali
	Score.connect(_on_score)
	Death.connect(_on_death)

func _process(_delta: float) -> void:
	
	if not Play and is_Dead and Input.is_action_just_pressed("Salta"):
		_restart_game()

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("Pausa"):
		get_tree().paused = not get_tree().paused

# Agiorna la score
func _on_score():
	current_score += 1

# Resetta la score 
func _on_death():
	Play = false
	is_Dead = true

# Resetta il gioco
func _restart_game() -> void:
	current_score = 0
	Play = true
	is_Dead = false
	get_tree().paused = false
	get_tree().call_deferred("change_scene_to_file", "res://Scene/game.tscn")
