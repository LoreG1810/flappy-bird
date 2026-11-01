extends Control

func _ready() -> void:
	self.modulate.a = 0.0

func _process(delta: float) -> void:
	if get_tree().paused:
		visible = true
		self.modulate.a = lerp(self.modulate.a, 1.0, 20 * delta)
	else:
		self.modulate.a = lerp(self.modulate.a, 0.0, 20 * delta)
		if self.modulate.a <= 0.1:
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
