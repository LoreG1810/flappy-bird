extends BaseBird

# Le variabili di base
var rete: NeuraNetwork = null
var id: int = 0
var tempo: float = 0.0
var score: int = 0
var is_alive := true

func prossimo_muro() -> Node2D:
	var next: Node2D = null
	for muro in get_tree().get_nodes_in_group("muri"):
		if muro.position.x + 100 < position.x:
			continue
		if next == null or muro.position.x < next.position.x:
			next = muro
	return next

func calcola_input() -> Array:
	var distanza := 1.0
	var dislivello := 0.0
	var velocita_muro := 0.0
	var muro := prossimo_muro()
	if muro != null:
		distanza = (muro.position.x - position.x) / 1920.0
		dislivello = (muro.position.y - position.y) / 1080.0
		velocita_muro = muro.velocita.y / 3.0
	return [
		clampf(distanza, -1.0, 1.0),
		clampf(dislivello, -1.0, 1.0),
		clampf(velocita.y / 25.0, -1.0, 1.0),
		clampf(velocita_muro, -1.0, 1.0)
	]

func muori():
	if not is_alive:
		return
	is_alive = false
	EventBus.AI_Death.emit(self)
	queue_free()

func _ready() -> void:
	add_to_group("bird")
	var testo := FileAccess.get_file_as_string("res://NeuralNetwork/FileJson/generazione.json")
	var dati = JSON.parse_string(testo)
	rete = NeuraNetwork.new()
	rete.carica(dati["popolazione"][48])

func _physics_process(delta: float) -> void:
	# Imposta il colore degli occhi con il negativo del player
	$Colore.color = Color(1.0 - EventBus.colore.r, 1.0 - EventBus.colore.g, 1.0 - EventBus.colore.b)

	if rete != null:
		tempo += delta
		rete.X = calcola_input()
		if rete.forward() > 0:
			jump()

		update(delta)
