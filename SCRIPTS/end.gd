extends Control

@onready var time_label =$timelabel
@onready var click = $click

# Called when the node enters the scene tree for the first time.

func _ready() -> void:
	time_label.text = Gamemanager.get_formatted_time()

func _input(event: InputEvent) -> void:
	if Input.is_key_pressed(KEY_SPACE):
		click.play()
		await get_tree().create_timer(0.15).timeout
		get_tree().change_scene_to_file("res://TSCN/start.tscn")
