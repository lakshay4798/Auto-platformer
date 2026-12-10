extends Node

var elapsed_time : float = 0.0
var is_running : bool = false
var game_started: bool = false
var last_scene_id : int = 0.0


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if is_running and not get_tree().paused:
		elapsed_time +=delta
	var scene = get_tree().current_scene
	if scene == null:
		return
	var scene_id = scene.get_instance_id()
	if scene_id != last_scene_id:
		last_scene_id = scene_id
		if scene.scene_file_path.ends_with("level_1.tscn"):
			reset_timer()
			start_timer()
			

func start_timer():
	is_running = true
	game_started = true

func stop_timer():
	is_running = false

func reset_timer():
	elapsed_time = 0.0
	is_running = false
	game_started = false

func get_formatted_time() -> String:
	var minutes = int(elapsed_time) /60
	var seconds = int(elapsed_time) % 60
	var milliseconds = int((elapsed_time - int(elapsed_time)) * 100)
	return "%02d:%02d:%02d" % [minutes, seconds, milliseconds]


func finish_game(body):
	if body.is_in_group("player") and game_started:
		stop_timer()
		print("ALL 10 LEVELS COMPLETED!")
		print("TOTAL TIME: ", get_formatted_time())
