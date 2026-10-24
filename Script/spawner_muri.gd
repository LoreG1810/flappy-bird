extends Node2D

# Carica la scena prima di inizializarla
var muri = preload("res://Scene/muri.tscn")
# Counter per decidere ogni quanto spawnare un muro
var i = 0

func _process(_delta: float) -> void:
	if i == 120:
		spawn_muri()
		i = 0
	else:
		i += 1

func spawn_muri():
	# Crea una istanza della scena
	var muri_scene = muri.instantiate()
	# Randomizza l'altezza del muro
	var y_muro = randf_range(300, 780)
	muri_scene.position = Vector2(2000,y_muro)
	# Aggiunge la scena al scene tree
	add_child(muri_scene)
