class_name Player extends CharacterBody2D

@export var move_speed: float = 100

func _get_input() -> void:
	var input_dir: Vector2 = Input.get_vector("move_left", "move_right", "move_up", "move_down")
	velocity = move_speed * input_dir

func _physics_process(_delta: float) -> void:
	_get_input()
	move_and_slide()
