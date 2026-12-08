extends Area2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.



func _on_body_entered(body: Node2D) -> void:
	if body.name == "player":
		body.SPEED = 600.0
		$"../player/Camera2D/Label".visible =true
		await get_tree().create_timer(2.0).timeout
		$"../player/Camera2D/Label".visible = false
