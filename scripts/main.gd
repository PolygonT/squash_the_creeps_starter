extends Node

@export var mob_scene: PackedScene

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$UserInterface/Retry.hide()

	# signals
	$MobTimer.timeout.connect(_on_mob_timer_timeout)
	$Player.die.connect(_on_player_die)
	$Player.score.connect(_on_player_score)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _unhandled_input(event: InputEvent):
	# restart the game when player press restart
	if event.is_action_pressed("restart") and $UserInterface/Retry.visible:
		get_tree().reload_current_scene()

func _on_mob_timer_timeout():
	var mob = mob_scene.instantiate()

	var mob_spawn_location = $SpawnPath/SpawnLocation
	mob_spawn_location.progress_ratio = randf()

	var player_position = $Player.position
	mob.initialize(mob_spawn_location.position, player_position)

	add_child(mob)

func _on_player_die():
	$MobTimer.stop()
	$UserInterface/Retry.show()

func _on_player_score():
	$UserInterface/ScoreLabel.score()
