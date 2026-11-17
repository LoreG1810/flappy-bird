extends CharacterBody2D

# VA MODIFICATO TUTTOOOO

# Definisce le variabili fondamentali
var accelerazione: Vector2 = Vector2(0, 0.5)
var velocita: Vector2 = Vector2(0, 0)

func _physics_process(_delta: float) -> void:
	$Colore.color = Color(1.0 - EventBus.colore.r, 1.0 - EventBus.colore.g, 1.0 - EventBus.colore.b)
	# Defiamo come funziona il movimento
	# Se il giocatrore Salta resettiamo la velocita
	if EventBus.Play:
		if Input.is_action_just_pressed("Salta"):
			velocita.y = -11.5

	# Incrementa la velocità per mezzo dell'acelerazione
	velocita += accelerazione
	position += velocita

	# Settiamo una rotazione in base alla velocità
	if velocita.y <= 23:
		rotation_degrees = lerp(rotation_degrees, (velocita.y / 11.5) * 45, 15.0 * _delta)
		
	if position.y >= 2000:
		queue_free()
