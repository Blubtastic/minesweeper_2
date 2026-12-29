extends Node3D

var new_position: Vector3 = position
var move_speed := 8

func move_to_position(pos: Vector3) -> void:
	new_position = pos


func _physics_process(delta: float) -> void:
	var remaining_distance: = position.distance_to(new_position)
	var is_still_moving := remaining_distance > 0.2
	var is_not_close := remaining_distance > 5
	if is_still_moving:
		position = lerp(position, new_position, delta*move_speed)
		look_at(new_position)
	$SuperFast.emitting = true if remaining_distance > 5 else false
	$SuperFast2.emitting = true if remaining_distance > 5 else false
	$"1P".rotation.x = 0.2 if is_not_close else 0.0
	$"2P2".rotation.x = 0.2 if is_not_close else 0.0
