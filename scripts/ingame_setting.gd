extends CanvasLayer

@onready var home_button: TextureButton = $HomeButton

func _ready():
	home_button.pressed.connect(_on_home_pressed)

func _on_home_pressed():
	get_tree().change_scene_to_file("res://scenes/menus/main_menu.tscn")
