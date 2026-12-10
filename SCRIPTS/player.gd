extends CharacterBody2D

@export var jumpsound: AudioStreamPlayer2D
@onready var animation = $AnimatedSprite2D
@onready var hit = $hit
@onready var exit = $"../exit"

@export var SPEED :int = 300
const JUMP_VELOCITY = -500.0


var direction: int = 1
var has_started: bool = false
var has_hit : int = 0
var was_on_wall := false
var has_die := false

func _input(_event: InputEvent) -> void:
	if Input.is_key_pressed(KEY_ESCAPE):
		get_tree().change_scene_to_file("res://TSCN/start.tscn")
	if Input.is_key_pressed(KEY_R):
		get_tree().change_scene_to_file("res://TSCN/level_1.tscn")
	if Input.is_key_pressed(KEY_F):
		get_tree().reload_current_scene()
	

func die() -> void:
	has_die = true
	set_physics_process(false)
	velocity = Vector2.ZERO
	animation.play("die2")

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
	if not has_started:
		animation.animation = "idle"
		if Input.is_action_just_pressed("ui_accept"):
			has_started = true
			animation.animation = "walk"
			animation.animation = "walk"
			get_tree().call_group("start_text" , "hide")
		move_and_slide()
		return
	# Handle jump.
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY
		#animation.animation = "jump"
		jumpsound.play()

	# Auto-run horizontally in the current direction.
	velocity.x = direction * SPEED

	# Move the character and detect collisions.
	if "level_2" in get_tree().current_scene.name.to_lower():
		if Input.is_key_pressed(KEY_S):
			SPEED = 250
		else:
			SPEED = 100
	if "level_7" in get_tree().current_scene.name.to_lower():
		#SPEED = 1000.0
		pass #make this level after some seconds player speed automatically fast , and screen p text bhi aanaa chaiye
	if "level_10" in get_tree().current_scene.name.to_lower():
		if Input.is_key_pressed(KEY_Q):
			SPEED = 500
		elif Input.is_key_pressed(KEY_S):
			SPEED = 100
		else:
			SPEED = 300
	move_and_slide()

	# Flip direction when colliding with a wall.
	if is_on_wall():
		hit.play()
		animation.animation = "walk"
		if not was_on_wall:
			has_hit +=1
			if has_hit >=10 and "level_4" in get_tree().current_scene.name.to_lower():
				exit.global_position = Vector2(100,478)
		var wall_normal = get_wall_normal()
		if wall_normal.x < 0:
			direction = -1
		elif wall_normal.x > 0:
			direction = 1

	# Flip sprite to match current direction.
	if direction == 1:
		animation.flip_h = false
	elif direction == -1:
		animation.flip_h = true
