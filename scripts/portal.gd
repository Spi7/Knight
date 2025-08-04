extends Area2D

const FILE_BEGIN = "res://scenes/levels/level_"
const FILE_END = ".tscn"
var activated := false
var pending_scene_path := ""

@onready var key_label: Label = $key_label
@onready var knight_swirl: AnimatedSprite2D = $knight_swirl
@onready var activate_swirl: AnimatedSprite2D = $activate_swirl

func _ready():
	knight_swirl.connect("animation_finished", Callable(self, "_on_knight_swirl_done"))


func _on_body_entered(body: Node2D) -> void:
	if activated:
		if body.is_in_group("Player"):
			var curr_scene_path = get_tree().current_scene.scene_file_path
			var lvl_str = curr_scene_path.get_file().get_basename().split("_")[-1]
			var next_lvl_num = int(lvl_str) + 1
			var next_lvl_path = FILE_BEGIN + str(next_lvl_num) + FILE_END
			knight_swirl_effect(body, next_lvl_path)
			
			if not GameManager.completed_levels.has(int(lvl_str)):
				GameManager.completed_levels.append(int(lvl_str)) #add the current lvl to the completed levels record
	else:
		show_label()

func activate_portal():
	activated = true
	activate_swirl.play("open")

func knight_swirl_effect(knight: Node2D, next_lvl_path: String):
	knight_swirl.global_position = global_position
	knight_swirl.visible = true
	knight_swirl.play("swirl_in")
	if knight.has_method("set_can_move"):
		knight.set_can_move(false)
	knight.hide()

	GameManager.entered_from_portal = true
	pending_scene_path = next_lvl_path

func _on_knight_swirl_done():
	if pending_scene_path != "":
		get_tree().change_scene_to_file(pending_scene_path)
		GameManager._init_after_scene_load()

func _on_body_exited(_body: Node2D) -> void:
	key_label.text = ""

func show_label():
	if not activated:
		key_label.text = "Grab the gem to\nunlock the portal."
		
	
