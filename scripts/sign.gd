extends Area2D

@export var sign_text: String = ""
@onready var label: Label = $Label

func _ready() -> void:
	label.text = sign_text
	label.visible = false  # Hide at first

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player"):
		label.visible = true

func _on_body_exited(body: Node2D) -> void:
	if body.is_in_group("Player"):
		label.visible = false
