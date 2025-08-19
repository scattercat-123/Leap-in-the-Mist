extends CharacterBody3D

var SPEED = 5.0
var JUMP_VELOCITY = 4.5
@export var camera : Camera3D
@export var spring : Node3D
var walking_speed = 2.2
var running_speed = 4.6
var running = false

@export var rotation_speed: float = 8.0  # controls smoothness

@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var visual: Node3D = $Visuals

func _physics_process(delta: float) -> void:
	# Run toggle
	if Input.is_action_pressed("run"):
		SPEED = running_speed
		running = true
	else:
		SPEED = walking_speed
		running = false

	# Gravity
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Jump
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY
		if animation_player.current_animation != "Jump":
			animation_player.play("Jump")

	# Movement
	var input_dir = Input.get_vector("A", "D", "W", "S")
	var direction = Vector3(input_dir.x, 0, input_dir.y).normalized()
	
	if direction != Vector3.ZERO:
		# Rotate to match camera yaw
		direction = direction.rotated(Vector3.UP, camera.global_rotation.y)

		# Smoothly rotate visual towards movement direction
		var target_rotation = atan2(direction.x, direction.z) # no extra negation
		var current_rotation = visual.rotation.y
		visual.rotation.y = lerp_angle(current_rotation, target_rotation, rotation_speed * delta)

		# Animations
		if running:
			if animation_player.current_animation != "Run":
				animation_player.play("Run")
		else:
			if animation_player.current_animation != "Walk":
				animation_player.play("Walk")

		# Apply movement
		velocity.x = direction.x * SPEED
		velocity.z = direction.z * SPEED
	else:
		if animation_player.current_animation != "Idle":
			animation_player.play("Idle")
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.z = move_toward(velocity.z, 0, SPEED)

	move_and_slide()
