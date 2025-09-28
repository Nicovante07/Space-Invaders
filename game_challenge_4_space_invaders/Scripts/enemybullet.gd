extends CharacterBody2D

const SPEED = 1000

func _physics_process(delta: float) -> void:
	velocity = Vector2.DOWN * SPEED
	
	move_and_slide()


func _on_timer_timeout() -> void:
	queue_free()
