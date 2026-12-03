class_name Bootstrap
extends Node

const MAIN_GAME : PackedScene = preload("uid://cap1562eb08js")

@export var _boot_game_data : BootGameData

func _ready() -> void:
	_boot.call_deferred()

func _boot() -> void:
	var game : MainGame = MAIN_GAME.instantiate()

	game.boot_data = _boot_game_data

	get_tree().change_scene_to_node(game)
