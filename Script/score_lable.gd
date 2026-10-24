extends CanvasLayer

@onready var score_lable: Label = $ScoreLable

func _process(_delta: float) -> void:
	var score: int = EventBus.current_score
	score_lable.text = "Score: " + str(score)
