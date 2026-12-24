class_name GridSquare extends StaticBody2D

enum states {PATH, WALL} # deprecate

const PATH_SPRITE := preload("uid://d0n2j35h5sn7m")
const WALL_SPRITE := preload("uid://bqqlqrkp00uge")
const PATH_SIZE: Vector2 = Vector2(144, 136)

var _mouse_on: bool = false
@onready var sprite_2d: Sprite2D = $Sprite2D
@onready var area_2d: Area2D = $Area2D

# up, right, down, left
# 0 = no wall, 1 = wall. (all 0s or all 1s not allowed)
var state: int = "0000"

func _ready() -> void:
	# TEST
	area_2d.mouse_entered.connect(_on_mouse_entered)
	area_2d.mouse_exited.connect(_on_mouse_exited)

func _process(_delta) -> void:
	match state:
		"0001": pass
		"0010": pass
		"0011": pass
		"0100": pass
		"0101": pass
		"0110": pass
		"0111": pass
		"1000": pass
		"1001": pass
		"1010": pass
		"1011": pass
		"1100": pass
		"1101": pass
		"1110": pass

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
