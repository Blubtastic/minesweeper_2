extends Node3D

#level_selects = get_tree().get_nodes_in_group("level_select_buttons")
@onready var player_model: Node3D = $PlayerModel
@onready var levels: Array[LevelSelectLevel] = [$Levels/SelectLevel1_1, $Levels/SelectLevel1_2, $Levels/SelectLevel1_3, $Levels/SelectLevel1_4, $Levels/SelectLevel2_1, $Levels/SelectLevel2_2, $Levels/SelectLevel2_3, $Levels/SelectLevel2_4, $Levels/SelectLevel3_1, $Levels/SelectLevel3_2, $Levels/SelectLevel3_3]
@onready var initially_selected_level: LevelSelectLevel = $Levels/SelectLevel1_1
var selected_level: LevelSelectLevel
@onready var selected_level_title: Label = $Control/SelectedLevelTitle

func _ready() -> void:
	selected_level = initially_selected_level
	for level in levels:
		level.was_hovered.connect(handle_was_hovered)
	$"PlayerModel/1P".visible = false if Globals.is_2p else true
	$"PlayerModel/2P2".visible = true if Globals.is_2p else false
	handle_focus_change(selected_level)

func move_to_position(new_position: Vector3) -> void:
	#player_model.position = Vector3(new_position.x, player_model.position.y, new_position.z)
	var new_player_position := Vector3(new_position.x, player_model.position.y, new_position.z)
	player_model.move_to_position(new_player_position)


func _input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed:
		if event.is_action_pressed("ui_left") and selected_level.left:
			handle_focus_change(selected_level.left)
		if event.is_action_pressed("ui_right") and selected_level.right:
			handle_focus_change(selected_level.right)
		if event.is_action_pressed("ui_up") and selected_level.up:
			handle_focus_change(selected_level.up)
		if event.is_action_pressed("ui_down") and selected_level.down:
			handle_focus_change(selected_level.down)
	handle_focus_change(selected_level)
	if event.is_action_pressed("ui_accept"):
		selected_level.change_to_level()


func handle_focus_change(new_level: LevelSelectLevel) -> void:
	selected_level = new_level
	for level in levels:
		level.release_focus()
	selected_level.grab_focus()
	move_to_position(selected_level.position)
	set_selected_level_title()

func handle_was_hovered(body: LevelSelectLevel) -> void:
	handle_focus_change(body)


func set_selected_level_title() -> void:
	var group_texts: Dictionary[int, String] = {
		1: "Easy",
		2: "Medium",
		3: "Hard",
	}
	selected_level_title.text = group_texts[selected_level.group] + " " + str(selected_level.level)
