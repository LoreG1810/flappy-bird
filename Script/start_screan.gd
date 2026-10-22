extends Node2D

func _pressed() -> void:
	get_tree().call_deferred("change_scene_to_file", "res://Scene/game.tscn")
 
