extends CharacterBody2D

# Definisce le variabili fondamentali
var accelerazione: Vector2 = Vector2(0, 0.5)
var velocita: Vector2 = Vector2(0, 0)
var score: int = 0

func _ready() -> void:
	EventBus._Score.connect(_score)
	EventBus.Death.connect(_death)

func _physics_process(_delta: float) -> void:
	# Defiamo come funziona il movimento
	# Se il giocatrore Salta resettiamo la velocita
	if Input.is_action_just_pressed("Salta"):
		velocita.y = -11.5

	# Altrimenti incrementiamo la velocità per mezzo dell'acelerazione
	else:
		position += velocita
		velocita += accelerazione

	# Settiamo una rotazione in base alla velocità
	if velocita.y <= 20:
		rotation_degrees = lerp(rotation_degrees, (velocita.y / 11.5) * 45, 15.0 * _delta)

# Agiorna la Score
func _score() -> void:
	score += 1
	print(score)

# Stampa un mesagio di morte
func _death() -> void:
	print("Hai perso! =(")
