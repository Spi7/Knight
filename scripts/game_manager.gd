extends Node

var entered_from_portal := false
var score = 0
var total_coins = 0
var label

#levels
var completed_levels := []

func _ready():
	if get_tree().current_scene.scene_file_path == "res://scenes/game.tscn":
		#print("Starting in game scene, switching to level_1")
		get_tree().change_scene_to_file.call_deferred("res://scenes/levels/level_1.tscn")

	call_deferred("_init_after_scene_load")

func _init_after_scene_load():
	await get_tree().process_frame  # ensure the new scene is ready
	await get_tree().process_frame  # wait an extra frame for safety
	
	#print("Root scene node name:", get_tree().current_scene.name)
	label = ScoreLabel.get_node("score_label")
	reset_point()
	count_total_coins()
	update_label()

func count_total_coins():
	var current_scene = get_tree().current_scene
	var current_scene_coin = current_scene.get_node_or_null("coins")
	
	if current_scene_coin == null:
		total_coins = 0
	else:
		total_coins = current_scene_coin.get_child_count()

func add_point():
	score += 1
	update_label()

func reset_point():
	score = 0
	update_label()

func update_label():
	if label:
		label.text = str(score) + "/" + str(total_coins) + " coins"
		
