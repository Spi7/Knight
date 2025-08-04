extends Control

@onready var home_button: TextureButton = $Header/HBoxContainer/Home_Button

func _ready() -> void:
	# Connect home button
	home_button.pressed.connect(on_home_button_pressed)
	
	# Setup level buttons
	for child in get_children_recursive(self):
		if child is TextureButton and child.name.begins_with("Lvl"):
			var level_num = int(child.name.substr(3))
			
			# Connect button signal with level number parameter
			child.pressed.connect(_on_level_button_pressed.bind(level_num))
			
			# Set button disabled state
			if level_num == 1:
				child.disabled = false  # Level 1 always unlocked
			else:
				child.disabled = not GameManager.completed_levels.has(level_num - 1)

func _on_level_button_pressed(level_num: int) -> void:
	var lvl_scene_path = "res://scenes/levels/level_%d.tscn" % level_num
	
	if ResourceLoader.exists(lvl_scene_path):
		# Change scene - GameManager will handle its own initialization
		get_tree().change_scene_to_file(lvl_scene_path)
	else:
		print("Scene not found: ", lvl_scene_path)

func get_current_button() -> TextureButton:
	# Get the pressed button
	for child in get_children_recursive(self):
		if child is TextureButton and child.is_pressed():
			return child
	return null

func get_children_recursive(node: Node) -> Array:
	var result = []
	for child in node.get_children():
		result.append(child)
		result += get_children_recursive(child)
	return result

func on_home_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/menus/main_menu.tscn")
