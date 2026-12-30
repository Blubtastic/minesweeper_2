extends Node3D

@onready var spot_left: SpotLight3D = $SpotLight3D1P
@onready var spot_right: SpotLight3D = $SpotLight3D2P
@onready var spot_bottom: SpotLight3D = $SpotLight3D2Settings
var left: = 0.0
var right: = 0.0
var bottom: = 0.0

@onready var leftEyes: Node3D = $Left
@onready var rightEyes: Node3D = $Right
@onready var bottomEyes: Node3D = $Bottom


func _process(delta: float) -> void:
	spot_left.light_energy = lerp(spot_left.light_energy, left, delta*25)
	spot_right.light_energy = lerp(spot_right.light_energy, right, delta*25)
	spot_bottom.light_energy = lerp(spot_bottom.light_energy, bottom, delta*25)

func one_car() -> void:
	left = 1.0
	right = 0.0
	bottom = 0.0
	leftEyes.visible = true
	rightEyes.visible = false
	bottomEyes.visible = false

func two_cars() -> void:
	left = 1.0
	right = 1.0
	bottom = 0.0
	leftEyes.visible = true
	rightEyes.visible = true
	bottomEyes.visible = false

func no_cars() -> void:
	left = 0.0
	right = 0.0
	bottom = 1.0
	leftEyes.visible = false
	rightEyes.visible = false
	bottomEyes.visible = true
