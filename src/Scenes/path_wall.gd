class_name GridSquare extends StaticBody2D

# two cases:
# if state = WALL then update collision layers, gray color
# if state = PATH then update collision layers, brownish color

enum states {PATH, WALL}

const PATH_SPRITE := preload("uid://d0n2j35h5sn7m")
const WALL_SPRITE := preload("uid://bqqlqrkp00uge")
const PATH_SIZE: Vector2 = Vector2(144, 136)

var _mouse_on: bool = false
@onready var sprite_2d: Sprite2D = $Sprite2D
@onready var area_2d: Area2D = $Area2D

var state: int = states.WALL

func _ready() -> void:
	area_2d.mouse_entered.connect(_on_mouse_entered)
	area_2d.mouse_exited.connect(_on_mouse_exited)

func _process(_delta) -> void:
	match state:
		states.PATH:
			sprite_2d.texture = PATH_SPRITE
		states.WALL:
			sprite_2d.texture = WALL_SPRITE

# (the function below is temporary!)
func _input(_event: InputEvent) -> void:
	if Input.is_action_just_pressed("ui_click") and _mouse_on:
		change_state()

## Changes the grid square from path to wall or vice versa
func change_state() -> void:
	match state:
		states.PATH: state = states.WALL
		states.WALL: state = states.PATH

func _on_mouse_entered():
	_mouse_on = true
	scale *= 1.1

func _on_mouse_exited():
	_mouse_on = false
	scale /= 1.1
