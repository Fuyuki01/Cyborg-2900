extends CharacterBody2D

@export var p_speed: float = 250
@export var p_dash_speed: float = p_speed * 6
@export var acceleration: float = 50
@export var p_jump_speed: float = -p_speed * 2.2
@export var gravity: float = p_speed * 3 
@export var down_gravity_factor: float = 2
@export var p_sprite_scale: int = 4
@onready var p_animation_node: AnimatedSprite2D = $Node2D/AnimatedSprite2D
@onready var p_attack_animation_node: AnimatedSprite2D = $Node2D/AttackAnimation
@onready var p_dash_timer: Timer = $DashTimer
var dashed: bool = false

enum State{IDLE, RUN, DASH, ATTACK, JUMP, DOWN}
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
	if Input.is_action_pressed("ui_accept") and is_on_floor():
		velocity.y = p_jump_speed
		current_state = State.JUMP
	
	var direction = Input.get_axis("ui_left", "ui_right")
	
	if direction == 1:
		current_direction = Direction.RIGHT
	elif direction == -1:
		current_direction = Direction.LEFT
	
	if current_state == State.ATTACK:
		velocity.x = 0
		return
	
	if Input.is_action_just_pressed("ui_shift") and is_on_floor() and not current_state == State.JUMP:
		p_dash_timer.start()
		dashed = true
		if current_direction == Direction.RIGHT:
			velocity.x = p_dash_speed
		else:
			velocity.x= -p_dash_speed
		current_state = State.DASH
	elif Input.is_action_just_pressed("Attack"):
		current_state = State.ATTACK
		attack_animation()
	
	elif not dashed:
		if direction == 0:
			velocity.x = move_toward(velocity.x, 0, acceleration)
		else:
			velocity.x = move_toward(velocity.x, p_speed * direction, acceleration)


func apply_gravity(delta: float) -> void:
	if current_state == State.JUMP:
		velocity.y += gravity * delta
	else:
		velocity.y += gravity * down_gravity_factor * delta

func attack_animation() -> void:
	if current_state == State.ATTACK:
		if current_direction == Direction.RIGHT:
			p_attack_animation_node.flip_h = false
		else:
			p_attack_animation_node.flip_h = true
		p_animation_node.visible = false
		p_attack_animation_node.visible = true
	

func attack_animation_finished() -> void:
	p_animation_node.visible = true
	p_attack_animation_node.visible = false

func update_state() -> void:
	if dashed:
		return
	
	match current_state:
		State.IDLE:
			if dashed:
				current_state = State.DASH
			elif velocity.x != 0:
				current_state = State.RUN
		
		State.RUN:
			if dashed:
				current_state = State.DASH
			elif velocity.x == 0:
				current_state = State.IDLE
			elif not is_on_floor() and velocity.y < 0:
				current_state = State.JUMP
			elif  not is_on_floor() and velocity.y > 0:
				current_state = State.DOWN
			
		State.DASH:
			if velocity.x == 0:
				current_state = State.IDLE
			else:
				current_state = State.RUN
			
		State.ATTACK:
			return
			
		State.JUMP when velocity.y > 0 and not is_on_floor():
			current_state = State.DOWN
		
		State.DOWN when is_on_floor():
			if velocity.x == 0:
				current_state = State.IDLE
			else:
				current_state = State.RUN
				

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
		State.JUMP: p_animation_node.play("Jump")
		State.DOWN: p_animation_node.play("Down")
		State.DASH: p_animation_node.play("Dash")
		State.ATTACK: p_attack_animation_node.play("Attack")

func _on_dash_timer_timeout() -> void:
	dashed = false


func _on_attack_animation_animation_finished() -> void:
	if p_attack_animation_node.animation == "Attack":
		if dashed:
			current_state = State.DASH
		elif velocity.x == 0:
			current_state = State.IDLE
		else:
			current_state = State.RUN
	attack_animation_finished()
