class_name  DeathZone
extends Area2D

func _ready() -> void:
	# Collega i segniali alle funzioni
	body_entered.connect(_entra_il_corpo)
	EventBus._Death.connect(_restart_game)

# Quando entri nella zona viene mandato un segnale di morte "Death"
func _entra_il_corpo(corpo: Node2D) -> void:
	if corpo.is_in_group("player"):
		EventBus._Death.emit()

# Quando muori restarta il gioco
func _restart_game() -> void:
	get_tree().call_deferred("change_scene_to_file", "res://Scene/game.tscn")
