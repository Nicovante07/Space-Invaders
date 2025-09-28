extends Node2D

@export var special_enemy : PackedScene
@onready var shoot_timer: Timer = $ShootTimer

var score = 00


func _ready() -> void:
	print(score)
	shoot_timer.start()

func _on_special_enemy_special_points() -> void:
	score += 10
	print(score)


func _on_special_enemy_spawn_timeout() -> void:
	var special = special_enemy.instantiate()
	special.position = Vector2(-65, 55)
	add_child(special)
	print("Special is here")


func _on_shoot_timer_timeout() -> void:
	var all_enemies: Array = get_tree().get_nodes_in_group("enemy")
	if all_enemies.size() == 0:
		return
	
	var shooter = all_enemies[randi() % all_enemies.size()]
	
	shooter.emit_signal("shoot_requested")
