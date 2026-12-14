class_name BaseBird
# Classe base che da caratteristiche al player e all'AI
extends CharacterBody2D

# Definisce le variabili fondamentali
var accelerazione: Vector2 = Vector2(0, 0.5)
var velocita: Vector2 = Vector2(0, 0)

func jump():
	velocita.y = -11.5
	
func update(delta):
	# Defiamo come funziona il movimento
	# Incrementa la velocità per mezzo dell'acelerazione
	velocita += accelerazione
	position += velocita

	# Settiamo una rotazione in base alla velocità
	if velocita.y <= 23:
		rotation_degrees = lerp(rotation_degrees, (velocita.y / 11.5) * 45, 15.0 * delta)

	# Se il player va troppo off screan viene rimosso per non occupare memoria
	if position.y >= 2000:
		queue_free()
