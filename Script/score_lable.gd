extends Label

func _ready() -> void:
	add_theme_color_override("font_color", EventBus.colore)

func _process(_delta: float) -> void:
	var score: int = EventBus.current_score
	text = "Score: " + str(score)
