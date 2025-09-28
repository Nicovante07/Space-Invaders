extends Area2D


var move_x = false
var move_right
var move_left

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	move_x = true
	
	if self.name == "First_Row" or self.name == "Third_Row":
		move_right = true
		move_left = false
	elif self.name == "Second_Row" or self.name == "Fourth_Row":
		move_right = false
		move_left = true


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if position.y >= 333:
		print("Game Over!")


func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("wall") and move_right:
		move_x = false
		await get_tree().create_timer(1.0, false, false, true).timeout
		position.y += 50
		move_x = true
		move_right = false
		move_left = true
	elif body.is_in_group("wall") and move_left:
		move_x = false
		await get_tree().create_timer(1.0, false, false, true).timeout
		position.y += 50
		move_x = true
		move_right = true
		move_left = false


func _on_timer_timeout() -> void:
	if move_x == true and move_right:
		position.x += 30
	elif move_x and move_left:
		position.x -= 30
