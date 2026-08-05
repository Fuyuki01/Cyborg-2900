extends Node2D

var button_type = null
@onready var fade_transition_node = $FadeTransition
@onready var fade_timer_node = $FadeTransition/FadeTimer
@onready var fade_animation_player_node = $FadeTransition/AnimationPlayer

func _ready() -> void:
	pass 


func _process(delta: float) -> void:
	pass


func _on_start_pressed() -> void:
	button_type = "Start"
	play_fade_in_animation()

func _on_settings_pressed() -> void:
	button_type = "Settings"
	play_fade_in_animation()

func _on_exit_pressed() -> void:
	button_type = "Exit"
	play_fade_in_animation()
	

func play_fade_in_animation() -> void:
	fade_transition_node.show()
	fade_timer_node.start()
	fade_animation_player_node.play("Fade_in")

func change_scene(scene) -> void:
	get_tree().change_scene_to_file(scene)
	

func _on_fade_timer_timeout() -> void:
	if button_type == "Start":
		change_scene("res://Scenes/PlayerSelectionMenu.tscn")
	elif button_type == "Settings":
		change_scene("res://Scenes/SettingsMenu.tscn")
	elif button_type == "Exit":
		get_tree().quit()
