extends Node2D

@export var player: Node2D
@onready var knight_swirl: AnimatedSprite2D = $knight_swirl

var original_camera: Camera2D

func _ready():
	if player == null:
		print("StartPortal: Player not assigned.")
		return

	# --- STEP 1: Freeze player ---
	player.visible = false
	if player.has_method("set_can_move"):
		player.set_can_move(false)
	if player.has_node("CollisionShape2D"):
		player.get_node("CollisionShape2D").disabled = true
	if player is CharacterBody2D:
		player.velocity = Vector2.ZERO
		player.set_physics_process(false)

	player.global_position = global_position

	# --- STEP 2: Play animation ---
	knight_swirl.global_position = global_position
	knight_swirl.visible = true
	knight_swirl.play("swirl_out")

	await knight_swirl.animation_finished

	# --- STEP 3: Move and restore player ---
	player.visible = true
	if player.has_node("CollisionShape2D"):
		player.get_node("CollisionShape2D").disabled = false
	if player is CharacterBody2D:
		player.set_physics_process(true)
	if player.has_method("set_can_move"):
		player.set_can_move(true)

	# Re-enable camera
	if original_camera:
		original_camera.enabled = true

	queue_free()
