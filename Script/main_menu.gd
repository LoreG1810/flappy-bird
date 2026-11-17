extends Control

func _process(delta: float) -> void:
	$ColorRect.color = EventBus.colore

func _on_gioca_pressed() -> void:
	# Fa partire il gioco
	get_tree().paused = false
	get_tree().call_deferred("change_scene_to_file", "res://Scene/game.tscn")

func _on_pva_pressed() -> void:
	pass # Replace with function body.

func _on_opzioni_pressed() -> void:
	pass # Replace with function body.

func _on_esci_pressed() -> void:
	# Quitta
	get_tree().quit()
