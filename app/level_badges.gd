extends MarginContainer


@onready var icon_clear: PanelContainer = $Icons/IconClear
@onready var icon_ace: PanelContainer = $Icons/IconAce
@onready var icon_full_clear: PanelContainer = $Icons/IconFullClear


func _ready() -> void:
	icon_clear.visible = Storage.get_current_level_reward(1)
	icon_ace.visible = Storage.get_current_level_reward(2)
	icon_full_clear.visible = Storage.get_current_level_reward(3)
