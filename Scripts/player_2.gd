extends CharacterBody2D

@export var p_speed: float = 250
@export var p_dash_speed: float = p_speed * 6
@export var acceleration: float = 50
@export var p_jump_speed: float = -p_speed * 2.2
@export var gravity: float = p_speed * 3 
@export var down_gravity_factor: float = 2
@export var p_sprite_scale: int = 4
@onready var p_animation_node: AnimatedSprite2D = $AnimatedSprite2D

enum State{IDLE, RUN, DASH}
enum Direction{LEFT, RIGHT}
var current_state: State = State.IDLE
var current_direction: Direction = Direction.RIGHT

func _ready():
	pass


func _physics_process(delta: float) -> void:
	handle_input()
	apply_gravity(delta)
	update_state()
	update_animation()
	move_and_slide()
	

func handle_input() -> void:
	var direction = Input.get_axis("ui_left", "ui_right")
	
	if direction == 1:
		current_direction = Direction.RIGHT
	elif direction == -1:
		current_direction = Direction.LEFT
	
	if direction == 0:
		velocity.x = move_toward(velocity.x, 0, acceleration)
	else:
		velocity.x = move_toward(velocity.x, p_speed * direction, acceleration)

func apply_gravity(delta: float) -> void:
	velocity.y += gravity * delta

func update_state() -> void:
	match current_state:
		State.IDLE:
			if velocity.x != 0:
				current_state = State.RUN
		
		State.RUN:
			if velocity.x == 0:
				current_state = State.IDLE
			

func update_animation() -> void:
	#if velocity.x != 0:
		#p_animation_node.scale.x = sign(velocity.x) * p_sprite_scale
	if current_direction == Direction.RIGHT:
		p_animation_node.flip_h = false
	else:
		p_animation_node.flip_h = true
	
	match current_state:
		State.IDLE: p_animation_node.play("Idle")
		State.RUN: p_animation_node.play("Run")
