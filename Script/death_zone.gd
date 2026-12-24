class_name  DeathZone
extends Area2D

func _ready() -> void:
	# Collega i segniali alle funzioni
	body_entered.connect(_entra_il_corpo)

# Quando entri nella zona viene mandato un segnale di morte "Death"
func _entra_il_corpo(corpo: Node2D) -> void:
	if corpo.is_in_group("player"):
		EventBus.Death.emit()
	elif corpo.is_in_group("bird"):
		corpo.muori()
