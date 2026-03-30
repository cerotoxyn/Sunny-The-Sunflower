extends Area2D

@export var score_value: int = 1

var collected: bool = false

@onready var pickup_sound: AudioStreamPlayer = $PickupSound
@onready var collision_shape: CollisionShape2D = $CollisionShape2D
@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D

func _ready() -> void:
	monitoring = true
	monitorable = true

func _on_body_entered(body: Node2D) -> void:
	if collected:
		return

	if body.is_in_group("player"):
		collected = true

		var hud = get_tree().get_first_node_in_group("hud")
		if hud and hud.has_method("add_score"):
			hud.add_score(score_value)

		collision_shape.set_deferred("disabled", true)

		if animated_sprite:
			animated_sprite.visible = false

		if pickup_sound:
			pickup_sound.play()
			await pickup_sound.finished

		queue_free()
