extends Area2D

@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var animation_player: AnimationPlayer = $AnimationPlayer

@onready var portal: Area2D = null

func _ready():
	portal = get_parent().get_node("portal")

func _on_body_entered(_body: Node2D) -> void:
	animation_player.play("pickup")
	portal.activate_portal()
