extends Area2D

@onready var game_manager: Node = %GameManager
@onready var pickup_sound: AudioStreamPlayer2D = $PickupSound
@onready var collision_shape_2d: CollisionShape2D = $CollisionShape2D

func _on_body_entered(body: Node2D) -> void:
	game_manager.add_point()
	
	# Hide the coin
	hide()
	collision_shape_2d.set_deferred('disabled', true)
	
	# Play the pickup sound
	pickup_sound.play()
	

func _on_pickup_sound_finished() -> void:
	queue_free()
