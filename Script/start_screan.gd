extends Node2D

# Strata il gioco
func _pressed() -> void:
	get_tree().paused = false
	get_tree().call_deferred("change_scene_to_file", "res://Scene/game.tscn")
 
