class_name TestLevel02
extends BaseLevel
## PLACEHOLDER: This script and corresponding scene exists only to provide a level for demonstrating the project foundation.
## It is not intended as an example of a completed level scene or script.

# DEBUG: Testing preloading scenes for faster swap, update to create a proper reference
#const BATTLE_SCENE = preload("uid://b144aly8fprew")
#const BATTLE_UI = preload("uid://crwgde4f1udwl")

## FUTURE (level): Replace with the actual level implementation.

@onready var player_spawn_marker: PlayerSpawn = $LevelObjects/PlayerSpawn
# FUTURE (camera): This will be moved to camera system/manager
@onready var player_camera: Camera2D = $LevelObjects/PlayerCamera

@onready var level_transition  : LevelTransition  = $Transitions/LevelTransition

@onready var battle_transition : BattleTransition = $Transitions/BattleTransition

func _ready() -> void:
	level_transition.transition_requested.connect(_on_level_transition_requested)
	battle_transition.transition_requested.connect(_on_battle_transition_requested)

func get_default_player_spawn() -> Vector2:
	return player_spawn_marker.global_position

func get_player_camera() -> Camera2D:
	return player_camera
