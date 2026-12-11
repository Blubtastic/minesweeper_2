extends Area3D
class_name LevelSelectLevel

@onready var level_name: Label3D = $LevelName
@export var group: int = 1
@export var level: int = 1

@export var left: Area3D
@export var right: Area3D
@export var up: Area3D
@export var down: Area3D


@onready var check: Sprite3D = $RewardIcons/Check
@onready var ace: Sprite3D = $RewardIcons/Ace
@onready var full_clear: Label3D = $RewardIcons/FullClear


signal was_hovered(body: LevelSelectLevel)


func _ready() -> void:
	level_name.text = str(group) + "-" + str(level)
	check.visible = Storage.get_level_reward(group, level, 1)
	ace.visible = Storage.get_level_reward(group, level, 2)
	full_clear.visible = Storage.get_level_reward(group, level, 3)

	mouse_entered.connect(_on_mouse_entered)
	mouse_exited.connect(_on_mouse_exited)


# HANDLE LEFT CLICK
func _on_input_event(_camera: Node, event: InputEvent, _event_position: Vector3, _normal: Vector3, _shape_idx: int) -> void:
	was_hovered.emit(self)
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
		change_to_level()


func change_to_level() -> void:
	Globals.current_level = level
	var path := 'res://levels/level_' + str(int(group)) + '_' + str(int(level)) + '.tscn'
	get_tree().change_scene_to_file(path)


# HANDLE VISUAL FOCUS
func grab_focus() -> void:
	$FocusMesh.visible = true

func release_focus() -> void:
	$FocusMesh.visible = false


func _on_mouse_entered() -> void:
	Input.set_default_cursor_shape(Input.CURSOR_POINTING_HAND)
func _on_mouse_exited() -> void:
	Input.set_default_cursor_shape(Input.CURSOR_ARROW)
