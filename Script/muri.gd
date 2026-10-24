extends Node2D

# Velocità Iniziale dei muri
var velocita: Vector2 = Vector2(-5,0)

var score: int = EventBus.current_score
var value: int = randi_range(0, 100)
var value2: int = randi_range(0, 1)
var shift := false

func _ready() -> void:
	# Fa in modo che i muri siano rapresentati sotto il Player
	z_index = -1
	
	if score <= 5:
		pass

	elif score <= 10:
		if value <= 90:
			pass
		else:
			shift = true

	elif score <= 20:
		if value <= 50:
			pass
		else:
			shift = true

	elif score <= 30:
		if value <= 33:
			pass
		else:
			shift = true

	else:
		if value <= 10:
			pass
		else:
			shift = true

	if shift:
		if value2 == 1:
			velocita.y = -2
		elif value2 == 0:
			velocita.y = 2

func _physics_process(_delta: float) -> void:
	if position.y <= 300 or position.y >= 780:
		velocita.y *= -1

	position += velocita
	# Se va off screan lo elimina per non occupare spazio in memoria
	if position.x <= -100:
		queue_free()
