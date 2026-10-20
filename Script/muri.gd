extends Node2D

# Velocità Iniziale dei muri
var velocita: Vector2 = Vector2(-5,0)

func _ready() -> void:
	# Fa in modo che i muri siano rapresentati sotto il Player
	z_index = -1

func _physics_process(_delta: float) -> void:
	position += velocita
