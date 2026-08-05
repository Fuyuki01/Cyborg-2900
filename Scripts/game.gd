extends Node2D

var characters = [preload("res://Characters/Player.tscn"), preload("res://Characters/Player2.tscn")]

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var player = characters[GameData.character_selected].instantiate()
	add_child(player)
	player.global_position = Vector2(-319.0, 553)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
