extends BaseBird

# VA MODIFICATO TUTTOOO

func _physics_process(delta: float) -> void:
	# Imposta il colore degli occhi con il negativo del player
	$Colore.color = Color(1.0 - EventBus.colore.r, 1.0 - EventBus.colore.g, 1.0 - EventBus.colore.b)
	
	# Se la rete neurale vuole il personaggio salta
#	if NeuralNetwork.vuole? = true:
#		jump()

	update(delta)
