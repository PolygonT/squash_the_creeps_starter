extends Label

var curr_score = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func score(amount = 1):
	curr_score += amount
	update_text()

func update_text():
	text = "Score: %s" % curr_score
