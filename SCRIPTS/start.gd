extends Node2D


@onready var player = $player
@onready var click = $click


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	player.set_physics_process(false)
	player.animation.animation = "idle"
	

func _input(_event: InputEvent) -> void:
	if Input.is_key_pressed(KEY_SPACE):
		click.play()
		await get_tree().create_timer(0.15).timeout
		get_tree().change_scene_to_file("res://TSCN/level_1.tscn")


func _on_button_pressed() -> void:
	click.play()
	await get_tree().create_timer(0.15).timeout
	get_tree().change_scene_to_file("res://TSCN/level_1.tscn")
