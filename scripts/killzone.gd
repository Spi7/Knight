extends Area2D

@onready var timer: Timer = $Timer

func _on_body_entered(body: Node2D) -> void:
	print("You died!")
	var shape = body.get_node("CollisionShape2D")
	if shape:
		shape.call_deferred("set_disabled", true)
	
	if body.has_method("set_can_move"):
		body.set_can_move(false)
		
	Engine.time_scale = 0.5
	timer.start()

func _on_timer_timeout() -> void:
	Engine.time_scale = 1.0
	GameManager.reset_point()
	get_tree().reload_current_scene()
