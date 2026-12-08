extends Area2D

@onready var death = $death
@onready var player = $"."

func _ready() -> void:
	pass 

func _on_body_entered(body: Node2D) -> void:
	if body.name == "player":
		death.play()
		body.die()
		#playeranim.animation = 
		await get_tree().create_timer(1).timeout
		get_tree().reload_current_scene.call_deferred()
