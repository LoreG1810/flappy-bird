extends Node2D

# Carica la scena prima di inizializarla
var muri = preload("res://Scene/muri.tscn")
# Counter per decidere ogni quanto spawnare un muro
var time: float = 0

func _physics_process(delta: float) -> void:
	if EventBus.Play:
		# Ogni 2 secondi crea un muro
		if time >= 2:
			spawn_muri()
			time = 0
		else:
			time = time + delta

func spawn_muri():
	# Crea una istanza della scena
	var muri_scene = muri.instantiate()
	# Randomizza l'altezza del muro
	var y_muro = randf_range(300, 780)
	muri_scene.position = Vector2(2000,y_muro)
	# Aggiunge la scena al scene tree
	add_child(muri_scene)

func ricominca():
	for muro in get_tree().get_nodes_in_group("muri"):
		muro.queue_free()
	time = 2
