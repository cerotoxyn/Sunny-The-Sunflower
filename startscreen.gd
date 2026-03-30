extends Area2D

signal level_completed

func _ready() -> void:
	monitoring = true
	monitorable = true

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		emit_signal("level_completed")

	if body.is_in_group("player"):
		print("Player reached goal")
		emit_signal("level_completed")
