extends CharacterBody2D

@export var jumpsound: AudioStreamPlayer2D
@onready var animation = $AnimatedSprite2D

const SPEED = 300.0
const JUMP_VELOCITY = -500.0

# 1 = right, -1 = left (kept outside _physics_process so it persists)
var direction: int = 1


func _input(event: InputEvent) -> void:
	if Input.is_key_pressed(KEY_T):
		position = Vector2(0,60)
	if Input.is_key_pressed(KEY_R):
		get_tree().reload_current_scene()
	
	
func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY
		jumpsound.play()

	# Auto-run horizontally in the current direction.
	velocity.x = direction * SPEED

	# Move the character and detect collisions.
	move_and_slide()

	# Flip direction when colliding with a wall.
	if is_on_wall():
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
