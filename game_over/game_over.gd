extends Control

@onready var try_again: Button = $Elements/Control/VBoxContainer/TryAgain

@export var max_blur: float = 3
@export var blur_speed: float = 12
@onready var elements: Control = $Elements
@onready var blur: TextureRect = $Blur
@onready var dim: ColorRect = $Dim

var amount: float = 0.0
var blur_has_started: bool = false


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	elements.visible = false
	start_blur_after_delay()
	await get_tree().create_timer(1.2).timeout
	elements.visible = true
	try_again.grab_focus()
	dim.modulate.a = 0.0


func _physics_process(delta: float) -> void:
	if blur_has_started:
		amount += delta*blur_speed
	if amount < max_blur:
		blur.material.set_shader_parameter("amount", amount)
		dim.modulate.a = amount / 8


func start_blur_after_delay(delay: float = 1) -> void:
	await get_tree().create_timer(delay).timeout
	blur_has_started = true


func _on_try_again_pressed() -> void:
	Globals.reset_level()
	get_tree().reload_current_scene()

func _on_world_map_pressed() -> void:
	get_tree().change_scene_to_file("res://level_select/world_map.tscn")

func _on_main_menu_pressed() -> void:
	get_tree().change_scene_to_file("res://menu_main/menu_main.tscn")
