class_name BattleSceneBeach
extends Node2D

const WORLD_TRANSITION_DURATION : float = 0.75


## How long the camera transitin lasts (based on World transition time)
const CAMERA_TRANSITION_DURATION : float = 1.125

const CAMERA_FINAL_POSITION : float = -16.0

var _arena_shader_material : ShaderMaterial = null  ## Shader Material used to tild the battle scene

var _transition_tween : Tween = null

@onready var arena_ground: TextureRect = $BattleArena/ArenaGround
@onready var battle_camera : Camera2D = $Camera2D

@onready var button_play: Button = %ButtonPlay
@onready var button_reset: Button = %ButtonReset

func _ready() -> void:
	#align_spell_area() # Spell layer is a canvas layer and must be moved
	_arena_shader_material = arena_ground.material
	if _arena_shader_material == null:
		push_error("Material was not found")

	# DEBUG
	button_play.pressed. connect(_on_button_pressed      )
	button_reset.pressed.connect(_on_button_reset_pressed)

func _play_battle_intro_animation() -> void:
	if _transition_tween:
		_transition_tween.kill()

	# Ensure correct starting position
	_reset_battle_view()

	_transition_tween = create_tween()
	_transition_tween.set_parallel(true)

	# Moving the world
	_transition_tween.tween_method(
			_set_shader_progress, 0.0, 1.0, WORLD_TRANSITION_DURATION
	).set_trans(Tween.TRANS_LINEAR)

	# CAMERA - Delay set to avoid apparent object movement during start of transition
	#          Duration is a bit longer for cinematic purposes
	_transition_tween.tween_property(
			battle_camera, "position:y", CAMERA_FINAL_POSITION, CAMERA_TRANSITION_DURATION
	).set_delay(0.54).set_trans(Tween.TRANS_LINEAR).set_ease(Tween.EASE_IN)



func _reset_battle_view() -> void:
	battle_camera.position.y = 0.0
	_set_shader_progress(0.0)




func _on_button_pressed() -> void:
	_play_battle_intro_animation.call_deferred()


func _on_button_reset_pressed() -> void:
	_reset_battle_view()


func _set_shader_progress(progress : float) -> void:
	_arena_shader_material.set_shader_parameter(&"transition", progress)
