extends CharacterBody2D

@export var goblin_speed: float = 300
@export var gravity: float = goblin_speed * 2
@onready var goblin_animation_node: AnimatedSprite2D = $AnimatedSprite2D
@onready var player_node: CharacterBody2D
@export_range(-1, 1) var dir: int = 1

enum State{IDLE}
var current_state: State = State.IDLE

func _ready() -> void:
	if GameData.character_selected == 0:
		player_node = get_parent().get_node("Player")
	else:
		player_node = get_parent().get_node("Player2")
	
	if dir == 0:
		dir = 1
	goblin_animation_node.flip_h = false if dir == 1 else true
	

func _physics_process(delta: float) -> void: 
	wall_and_floor_check(delta)
	apply_gravity(delta)
	update_state()
	update_animation()
	move_and_slide()

func wall_and_floor_check(delta: float) -> void:
	if dir == 1 and (!$rightRay.is_colliding() or $rightWallRay.is_colliding()):
		goblin_animation_node.flip_h = true
		dir = 0
		wait_dir_change(-1)
	if dir == -1 and (!$leftRay.is_colliding() or $leftWallRay.is_colliding()):
		goblin_animation_node.flip_h = false
		dir = 0
		wait_dir_change(1)
	
	velocity.x = lerp(velocity.x, dir * goblin_speed, 10.0*delta)

func apply_gravity(delta: float) -> void:
	if not is_on_floor():
		velocity.y += gravity * delta

func wait_dir_change(desired_dir: int) -> void:
	get_tree().create_timer(0.5).timeout
	dir = desired_dir

func update_state() -> void:
	pass

func update_animation() ->void:
	match current_state:
		State.IDLE: goblin_animation_node.play("Idle")

#
#func _on_enter_area_body_entered(body: Node2D) -> void:
	#if body == player_node:
		#get_tree().call_deferred("reload_current_scene")
