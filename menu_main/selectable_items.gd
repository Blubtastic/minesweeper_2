extends Node3D

@export var left_range: = [-1.346, -0.905]
@export var right_range: = [-1.402, -0.947]
@export var bottom_range: = [-1.255, -1.129]
var left_target: float = left_range[0]
var right_target: float = right_range[0]
var bottom_target: float = bottom_range[0]

@onready var left_group: Node3D = $Left
@onready var right_group: Node3D = $Right
@onready var bottom_group: Node3D = $Bottom

var animation_speed: = 10


func _process(delta: float) -> void:
	left_group.position = lerp(left_group.position, Vector3(left_group.position.x, left_target, left_group.position.z), delta*animation_speed)
	right_group.position = lerp(right_group.position, Vector3(right_group.position.x, right_target, right_group.position.z), delta*animation_speed)
	bottom_group.position = lerp(bottom_group.position, Vector3(bottom_group.position.x, bottom_target, bottom_group.position.z), delta*animation_speed)


func one_car() -> void:
	left_target = left_range[1]
	right_target = right_range[0]
	bottom_target = bottom_range[0]

func two_cars() -> void:
	left_target = left_range[0]
	right_target = right_range[1]
	bottom_target = bottom_range[0]

func no_cars() -> void:
	left_target = left_range[0]
	right_target = right_range[0]
	bottom_target = bottom_range[1]
