extends Area2D

@export var bounce_force := -800  # Adjust as needed (negative = up)
@onready var animation: AnimationPlayer = $AnimationPlayer


func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player"):
		if body.has_method("apply_bounce"):
			body.apply_bounce(bounce_force)
		animation.play("squish_bounce")
