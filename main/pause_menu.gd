extends Control


@onready var resume: Button = $VBoxContainer/VBoxContainer/Resume
@onready var current_level_label: Label = $CurrentLevelLabel


func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	toggle_menu(false)


func toggle_menu(is_open: bool) -> void:
	# Force close if game over or level complete
	if Globals.is_level_over or Globals.is_level_failed:
		get_tree().paused = false
		visible = false
	else:
		visible = is_open
		if is_inside_tree():
			get_tree().paused = is_open
		if is_open:
			resume.grab_focus()
			current_level_label.text = "Level " + str(Globals.current_group) + " - " + str(Globals.current_level)


func _input(event: InputEvent) -> void:
	#if event is InputEventKey and event.pressed:
	if event.is_action_pressed("pause"):
		toggle_menu(true)


func _on_main_menu_pressed() -> void:
	toggle_menu(false)
	get_tree().change_scene_to_file("res://menu_main/menu_main.tscn")


func _on_restart_pressed() -> void:
	toggle_menu(false)
	Globals.reset_level()
	get_tree().reload_current_scene()


func _on_resume_pressed() -> void:
	toggle_menu(false)


func _on_world_map_pressed() -> void:
	toggle_menu(false)
	get_tree().change_scene_to_file("res://level_select/world_map.tscn")
