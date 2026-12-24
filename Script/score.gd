extends Area2D

func _ready() -> void:
	body_entered.connect(_update_score)

# Emetet il segnale che aggiorna la Score
func _update_score(corpo: Node2D) -> void:
	if corpo.is_in_group("player"):
		EventBus.Score.emit()
	elif corpo.is_in_group("bird"):
		corpo.score += 1
