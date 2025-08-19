extends Camera3D

@export var spring_arm: Node3D
@export var Lerp_power: float = 6
func _process(delta: float) -> void:
	position = lerp(position, spring_arm.position, delta*Lerp_power)
