extends Control

signal retry_requested

@onready var retry_button: Button = $RetryButton

func _ready() -> void:
	retry_button.pressed.connect(_on_retry_button_pressed)

func _on_retry_button_pressed() -> void:
	emit_signal("retry_requested")
