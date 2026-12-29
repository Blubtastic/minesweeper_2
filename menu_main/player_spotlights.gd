extends Node3D

@onready var spot_light_3d_1p: SpotLight3D = $SpotLight3D1P
@onready var spot_light_3d_2p: SpotLight3D = $SpotLight3D2P
var left: = 0.0
var right: = 0.0


func _process(delta: float) -> void:
	spot_light_3d_1p.light_energy = lerp(spot_light_3d_1p.light_energy, left, delta*25)
	spot_light_3d_2p.light_energy = lerp(spot_light_3d_2p.light_energy, right, delta*25)

func one_car() -> void:
	left = 1
	right = 0

func two_cars() -> void:
	left = 1
	right = 1

func no_cars() -> void:
	left = 0
	right = 0
