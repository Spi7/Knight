class_name MainMenu
extends Control

@onready var exit_button: TextureButton = $"MarginContainer/VBoxContainer/HBoxContainer/Exit Button"
@onready var level_button: TextureButton = $"MarginContainer/VBoxContainer/HBoxContainer/Level Button"
@onready var achievements_button: TextureButton = $"MarginContainer/VBoxContainer/HBoxContainer/Achievements Button"

func _ready() -> void:
	#connect the buttons w/ its corresponding func
	exit_button.button_down.connect(on_exit_pressed)
	level_button.button_down.connect(on_level_button_pressed)


func on_exit_pressed() -> void:
	get_tree().quit()

func on_level_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/menus/levels_menu.tscn")
