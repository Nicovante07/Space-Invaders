extends CharacterBody2D

signal shoot_requested

@export var bullet_scene : PackedScene
@onready var cannon: Node2D = $Cannon
@onready var timer: Timer = $Timer

func _ready() -> void:
	connect("shoot_requested", Callable(self, "_on_shoot_requested"))

func _on_shoot_requested():
	shoot()

func shoot():
	var enemy_bullet = bullet_scene.instantiate()
	enemy_bullet.global_position = cannon.global_position
	get_parent().add_child(enemy_bullet)
