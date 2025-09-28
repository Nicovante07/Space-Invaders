extends CharacterBody2D

@export var bullet_scene: PackedScene
@onready var cannon: Node2D = $Cannon
@onready var shoot_timer: Timer = $shootTimer

const SPEED = 450
var can_shoot = true

func _ready() -> void:
	position = Vector2(250, 650)

func _physics_process(delta: float) -> void:
	var direction
	direction = Input.get_axis("Left", "Right")
	
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()
	
	shoot()

func shoot():
	if Input.is_action_just_pressed("Shoot") and can_shoot:
		var bullet = bullet_scene.instantiate()
		bullet.global_position = cannon.global_position
		get_parent().add_child(bullet)
		
		can_shoot = false
		shoot_timer.start()
		


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group("bullet"):
		queue_free()


func _on_shoot_timer_timeout() -> void:
	can_shoot = true
