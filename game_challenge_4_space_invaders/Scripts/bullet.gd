extends CharacterBody2D

signal points

const SPEED = 1000

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass
	
func _physics_process(delta: float) -> void:
	velocity = Vector2.UP * SPEED
	
	move_and_slide()


func _on_timer_timeout() -> void:
	queue_free()


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group("enemy"):
		body.queue_free()   # destroy enemy
		queue_free()        # destroy bullet
		points.emit()
