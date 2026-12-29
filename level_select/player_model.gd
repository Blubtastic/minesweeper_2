extends Node3D

var new_position: Vector3 = position
var move_speed := 10

func move_to_position(pos: Vector3) -> void:
	new_position = pos


func _physics_process(delta: float) -> void:
	var remaining_distance: = position.distance_to(new_position)
	var is_still_moving := remaining_distance > 0.1
	if is_still_moving:
		position = lerp(position, new_position, delta*move_speed)
		look_at(new_position)
	$SuperFast.emitting = true if remaining_distance > 5 else false
