extends CanvasLayer

var score: int = 0
@onready var score_lable: Label = $ScoreLable

# Crea una variabile che contiene il lable e connette i segnali
func _ready() -> void:
	EventBus._Score.connect(_update_score)

# Aggiorna la variabile e il label
func _update_score():
	score += 1
	score_lable.text = "Score: " + str(score)
