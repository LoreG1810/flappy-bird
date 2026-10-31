extends Control 

func _process(_delta: float) -> void:
	
	if get_tree().paused:
		visible = true
	else:
		visible = false

func _on_continua_pressed() -> void:
	# Mette il gioco in "play"
	get_tree().paused = false

func _on_ricomincia_pressed() -> void:
	# Restarta il gioco
	EventBus._restart_game()

func _on_torna_al_menu_pressed() -> void:
	# Riporta al menù principale
	get_tree().paused = false
	get_tree().call_deferred("change_scene_to_file", "res://Scene/start_screen.tscn")

func _on_esci_pressed() -> void:
	# Chiude il gioco
	get_tree().quit()
