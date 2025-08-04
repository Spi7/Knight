extends AnimatableBody2D

@export var animated_on_contact := false
@export var disappear_after_animation = false

@export var already_played := false

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player") and not already_played:
		animated_on_contact = true  # <-- enable it only now
		already_played = true
		$PlatAnimationPlayer.play("move")

func _on_plat_animation_player_animation_finished(anim_name: StringName) -> void:
	if anim_name == "move" and disappear_after_animation:
		queue_free()
