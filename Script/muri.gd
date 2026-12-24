extends Node2D

# Velocità Iniziale dei muri
var velocita: Vector2 = Vector2(-5,0)
# Prende la score per decidere come si comporterà il muro
var score: int = EventBus.current_score
# Due variabili random per decidere se il muro si muove e come si muove
var rand_comportamento: int = randi_range(0, 100)
var rand_direction: int = randi_range(0, 1)
var rand_y_speed: int = randi_range(1, 3)
# Tipi di movimento
var shift := false

func _ready() -> void:
	add_to_group("muri")
	
	# Fa in modo che i muri siano rapresentati sotto il Player
	z_index = -1
	# Questa if gestisce il tipo di movimento che fa il muro
	if score <= 5:
		pass
	elif score <= 10:
		if rand_comportamento <= 90:
			pass
		else:
			shift = true
	elif score <= 20:
		if rand_comportamento <= 50:
			pass
		else:
			shift = true
	elif score <= 30:
		if rand_comportamento <= 33:
			pass
		else:
			shift = true
	else:
		if rand_comportamento <= 10:
			pass
		else:
			shift = true

	# Nel caso in cui il muro è shift decide se muoverlo verso l'alto o verso il basso
	if shift:
		if rand_direction == 0:
			velocita.y = -rand_y_speed
		elif rand_direction == 1:
			velocita.y = rand_y_speed

func _physics_process(_delta: float) -> void:
	if EventBus.Play:
		# Flippa la velocita verticale se sta andando offscreen 
		if position.y <= 300 or position.y >= 780:
			velocita.y *= -1

		# Effettua il movimento
		position += velocita

		# Se va off screan lo elimina per non occupare spazio in memoria
		if position.x <= -100:
			queue_free()
