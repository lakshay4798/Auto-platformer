extends Area2D

#@onready var player = $"."
@export var packedscene = PackedScene
@onready var complete = $sound

@export var wrong_door : bool = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


func _on_body_entered(body: Node2D) -> void:
	if wrong_door:
		return
	if body.name == "player":
		#player.set_physics_process(false)
		#body.set_physics_process(false)
		var wait_time := 0.0
		while is_instance_valid(body) and not body.is_on_floor() and wait_time < 1.0:
			await get_tree().physics_frame
			wait_time += get_physics_process_delta_time()

		if is_instance_valid(body):
			body.set_physics_process(false)
		complete.play()
		var tween := create_tween()
		tween.tween_property(get_tree().current_scene, "modulate", Color.BLACK, 0.8)
		await tween.finished
		get_tree().change_scene_to_packed.call_deferred(packedscene)
		
