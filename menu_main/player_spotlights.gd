extends Node3D

@onready var spot_light_3d_1p: SpotLight3D = $SpotLight3D1P
@onready var spot_light_3d_2p: SpotLight3D = $SpotLight3D2P

func one_car() -> void:
	spot_light_3d_1p.visible = true
	spot_light_3d_2p.visible = false

func two_cars() -> void:
	spot_light_3d_1p.visible = true
	spot_light_3d_2p.visible = true

func no_cars() -> void:
	spot_light_3d_1p.visible = false
	spot_light_3d_2p.visible = false
