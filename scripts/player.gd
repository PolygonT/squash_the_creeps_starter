extends CharacterBody3D

signal die
signal score

@export var curve: Curve
@export var speed_boost = 1.0
@export var jump_boost = 1.0
var ground_speed = 10.0 * speed_boost
var air_speed = 7.8 * speed_boost
var jump_velocity = 8.0 * jump_boost
const FALL_ACCELERATION = 20
const FALLING_BOOST = 3.5
const BOUNCE_VELOCITY = 6


func _physics_process(delta: float) -> void:
	# Add the gravity.
	var speed = ground_speed
	if not is_on_floor():
		# velocity += get_gravity() * delta
		var acc = FALL_ACCELERATION * delta
		if velocity.y <= 0:
			# falling
			acc *= FALLING_BOOST
		velocity.y -= acc
		speed = air_speed
	else:
		# Handle jump.
		if Input.is_action_just_pressed("jump"):
			velocity.y = jump_velocity


	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var input_dir := Input.get_vector("move_left", "move_right", "move_forward", "move_back")
	var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	if direction:
		velocity.x = direction.x * speed
		velocity.z = direction.z * speed
		$AnimationPlayer.speed_scale = 4
		$Pivot.basis = Basis.looking_at(direction)
	else:
		velocity.x = move_toward(velocity.x, 0.0, speed)
		velocity.z = move_toward(velocity.z, 0.0, speed)
		$AnimationPlayer.speed_scale = 1
	
	for index in range(get_slide_collision_count()):
		var collision = get_slide_collision(index)
		var collider = collision.get_collider()

		if collider == null:
			continue

		if collider.is_in_group("mob"):
			if Vector3.UP.dot(collision.get_normal()) > 0:
				# mob squashed
				collider.squash()
				score.emit()
				velocity.y = BOUNCE_VELOCITY
				break
			else:
				$CollisionShape3D.disabled = true
				player_die()
				
	move_and_slide()

	$Pivot.rotation.x = PI / 6 * velocity.y / jump_velocity

func player_die():
	set_physics_process(false)
	$CollisionShape3D.disabled = true
	hide()
	die.emit()

	
