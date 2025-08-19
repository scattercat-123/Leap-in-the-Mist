extends Node3D

@export var mouse_sensitivity: float = 0.005
@onready var hair = $"../Visuals/Skeleton3D/Ch42_Hair1_003"
@onready var eyelashes = $"../Visuals/Skeleton3D/Ch42__Eyelashes_003"
@onready var body = $"../Visuals/Skeleton3D/Ch42_Body1_003"
@onready var spring_arm := $SpringArm3D

func _ready() -> void:
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseMotion and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
		rotation.y -= event.relative.x * mouse_sensitivity
		rotation.x -= event.relative.y * mouse_sensitivity
		rotation.x = clamp(rotation.x, -PI/2, PI/4)
		
	# mouse zooming logic!
	if event.is_action_pressed("wheel_down") and spring_arm.spring_length < 20:
		spring_arm.spring_length = spring_arm.spring_length + 1
	if event.is_action_pressed("wheel_up") and spring_arm.spring_length > 0:
		spring_arm.spring_length = spring_arm.spring_length - 1
	
	# here, if i wanna go to first person, i can see the mouth and all which is very very scary. so it iwll hide when in first person.
	if spring_arm.spring_length == 0:
		hair.visible = false
		eyelashes.visible = false
		body.visible = false
	else:
		hair.visible = true
		eyelashes.visible = true
		body.visible = true

	# camera toggle logic
	if event.is_action_pressed("mouse_toggle"):
		if Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
			Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
		else:
			Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
