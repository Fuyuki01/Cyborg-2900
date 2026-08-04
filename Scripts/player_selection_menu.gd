extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass



func _on_vagabond_pressed() -> void:
	GameData.character_selected = 0
	get_tree().change_scene_to_file("res://Scenes/Game.tscn")




func _on_swordsman_pressed() -> void:
	GameData.character_selected = 1
	get_tree().change_scene_to_file("res://Scenes/Game.tscn")
