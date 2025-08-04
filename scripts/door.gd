extends Area2D

func _on_body_entered(body: Node2D) -> void:
	var curr_scene = get_tree().current_scene.scene_file_path
	var scene_name = curr_scene.get_file().get_basename()
	
	var match = scene_name.match("level(\\d+)") #Extract level #
	
	if match:
		var next_lvl = int(match.strings[1]) + 1
		var next_lvl_path = "res://scenes/levels/level" + str(next_lvl) + ".tscn"
		
		if ResourceLoader.exists(next_lvl_path):
			get_tree().change_scene_to_file(next_lvl_path)
		else:
			print("Next level is not found")
	
