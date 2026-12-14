extends BaseBird

func _physics_process(delta: float) -> void:
	# Imposta il colore degli occhi
	$Colore.color = EventBus.colore
	
	# Se il giocatrore Salta resettiamo la velocita
	if EventBus.Play:
		if Input.is_action_just_pressed("Salta"):
			jump()
	
	update(delta)
