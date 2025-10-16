extends CharacterBody3D

signal squashed

@export var min_speed = 10
@export var max_speed = 18

func _ready():
	# signals
	$VisibleOnScreenNotifier3D.screen_exited.connect(_visible_on_screen_notifier_3d_screen_exited)

func _physics_process(delta: float) -> void:
	move_and_slide()

# will call on the main scene
func initialize(start_position, player_position):
	player_position.y = 0
	look_at_from_position(start_position, player_position, Vector3.UP)
	rotate_y(randf_range(-PI / 4, PI / 4))

	var random_speed = randi_range(min_speed, max_speed)
	velocity = Vector3.FORWARD * random_speed;
	velocity = velocity.rotated(Vector3.UP, rotation.y)

	$AnimationPlayer.speed_scale = random_speed / min_speed * 3

func squash():
	squashed.emit()
	$CollisionShape3D.disabled = true
	queue_free()

func _visible_on_screen_notifier_3d_screen_exited():
	queue_free()
