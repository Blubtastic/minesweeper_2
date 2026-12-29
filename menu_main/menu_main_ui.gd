extends Control

class_name MainMenuUI


const WORLD_MAP = preload("uid://dec4vccolfnnv")
@export var version_number := '0.0.0'
@onready var version_num: Label = $AnchorBottomRight/VersionNum
@onready var single_player: Button = $MarginContainer/VBoxContainer2/SinglePlayer
@onready var co_op: Button = $MarginContainer/VBoxContainer2/CoOp
@onready var settings: CutoutButton = $MarginContainer/VBoxContainer2/Settings
var active_button := 1


func _ready() -> void:
	version_num.text = 'v' + version_number
	single_player.grab_focus()


func _process(_delta: float) -> void:
	if single_player.state == 2:
		active_button = 1
	if co_op.state == 2:
		active_button = 2
	if settings.state == 2:
		active_button = 3


func _on_single_player_pressed() -> void:
	Globals.is_2p = false
	get_tree().change_scene_to_packed(WORLD_MAP)


func _on_co_op_pressed() -> void:
	Globals.is_2p = true
	get_tree().change_scene_to_packed(WORLD_MAP)


func _on_settings_pressed() -> void:
	Storage.reset_saved_data()
