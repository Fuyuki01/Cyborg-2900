extends Node2D

var character_selected = null
@onready var fade_transition_node = $FadeTransition
@onready var fade_timer_node = $FadeTransition/FadeTimer
@onready var fade_animation_player_node = $FadeTransition/AnimationPlayer

func _ready() -> void:
	fade_transition_node.show()
	fade_animation_player_node.play("Fade_out")

func _process(delta: float) -> void:
	pass

func play_fade_in_animation() -> void:
	fade_transition_node.show()
	fade_timer_node.start()
	fade_animation_player_node.play("Fade_in")

func _on_fade_timer_timeout() -> void:
	GameData.character_selected = character_selected
	get_tree().change_scene_to_file("res://Scenes/Game.tscn")

func _on_vagabond_pressed() -> void:
	character_selected = 0
	play_fade_in_animation()

func _on_swordsman_pressed() -> void:
	character_selected = 1
	play_fade_in_animation()
