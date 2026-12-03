class_name DiamondHotbar
extends Control

signal ability_selected(ability_name : StringName)

@export var icon_list : Array[Node] = []

func _ready() -> void:
	for icon : AbilityIcon in icon_list:
		icon.action_selected.connect(_on_ability_icon_action.bind(icon))


func activate_ability_slot(selected_slot : int) -> void:
	if selected_slot < 0 or selected_slot >= icon_list.size():
		return

	var selected_ability : AbilityIcon = icon_list[selected_slot]
	selected_ability.try_start_action()

func _on_ability_icon_action(icon_selected : AbilityIcon) -> void:
	# Emit signal with chosen ability
	ability_selected.emit(icon_selected.ability_name)

	icon_selected.start_action()
	for icon : AbilityIcon in icon_list:
		icon.start_cooldown()
