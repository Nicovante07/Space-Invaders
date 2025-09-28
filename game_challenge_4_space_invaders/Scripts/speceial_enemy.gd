extends CharacterBody2D

signal special_points

const SPEED = 300

func _physics_process(delta: float) -> void:
	velocity = Vector2.RIGHT * SPEED
	
	move_and_slide()


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group("bullet"):
		queue_free()
		special_points.emit()


#func _on_timer_timeout() -> void:
	#queue_free()
