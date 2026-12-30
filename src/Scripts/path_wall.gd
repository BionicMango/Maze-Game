class_name GridSquare extends StaticBody2D

# States defined by what sides have walls in the cell
# R = Right, U = Up, L = Left, D = Down
# RULD should not be used (ideally), left for completeness
enum STATES {
	EMPTY,
	R, U, L, D,
	RU, RL, RD, UL, UD, LD,
	RUL, RUD, RLD, ULD,
	RULD
}

const PATH_SPRITE: Dictionary[String, Resource] = {
	"EMPTY": preload("uid://d0n2j35h5sn7m"),
	"CORNER": preload("uid://dc6pp71tg8los"),
	"DEADEND": preload("uid://qnk3mqnfnckg"),
	"SIDE": preload("uid://ch1ru1366jdem"),
	"WAYTHROUGH": preload("uid://y5wig15k1385"),
	"WALL": preload("uid://bqqlqrkp00uge")
}
const WALL_SPRITE := preload("uid://bqqlqrkp00uge")
const PATH_SIZE: Vector2 = Vector2(144, 136)

var _mouse_on: bool = false
var state: int = STATES.EMPTY

@onready var sprite_2d: Sprite2D = $Sprite2D
@onready var area_2d: Area2D = $Area2D
@onready var collision_shape_left: CollisionShape2D = $CollisionShapeLeft
@onready var collision_shape_right: CollisionShape2D = $CollisionShapeRight
@onready var collision_shape_up: CollisionShape2D = $CollisionShapeUp
@onready var collision_shape_down: CollisionShape2D = $CollisionShapeDown


func _ready() -> void:
	# TEST
	area_2d.mouse_entered.connect(_on_mouse_entered)
	area_2d.mouse_exited.connect(_on_mouse_exited)
	update_state(STATES.EMPTY)

func _process(_delta) -> void: pass

# Using a function instead of just changing variable directly.
# Sets the state variable to the desired state
# and refreshes sprite, collider etc.
func update_state(new_state: int):
	state = new_state
	var new_state_str: String = STATES.keys()[new_state]
	update_collider_states(new_state_str)
	match state:
		STATES.EMPTY:
			sprite_2d.texture = PATH_SPRITE.EMPTY
		
		STATES.R:
			sprite_2d.texture = PATH_SPRITE.SIDE
			sprite_2d.rotation_degrees = 180
		STATES.U:
			sprite_2d.texture = PATH_SPRITE.SIDE
			sprite_2d.rotation_degrees = 90
		STATES.L:
			sprite_2d.texture = PATH_SPRITE.SIDE
			sprite_2d.rotation_degrees = 0
		STATES.D:
			sprite_2d.texture = PATH_SPRITE.SIDE
			sprite_2d.rotation_degrees = -90
		
		STATES.RU:
			sprite_2d.texture = PATH_SPRITE.CORNER
			sprite_2d.rotation_degrees = -90
		STATES.RL:
			sprite_2d.texture = PATH_SPRITE.WAYTHROUGH
			sprite_2d.rotation_degrees = 0
		STATES.RD:
			sprite_2d.texture = PATH_SPRITE.CORNER
			sprite_2d.rotation_degrees = 180
		STATES.UL:
			sprite_2d.texture = PATH_SPRITE.CORNER
			sprite_2d.rotation_degrees = 0
		STATES.UD:
			sprite_2d.texture = PATH_SPRITE.WAYTHROUGH
			sprite_2d.rotation_degrees = 0
		STATES.LD:
			sprite_2d.texture = PATH_SPRITE.CORNER
			sprite_2d.rotation_degrees = 90
		
		STATES.RUL:
			sprite_2d.texture = PATH_SPRITE.DEADEND
			sprite_2d.rotation_degrees = 0
		STATES.RUD:
			sprite_2d.texture = PATH_SPRITE.DEADEND
			sprite_2d.rotation_degrees = -90
		STATES.RLD:
			sprite_2d.texture = PATH_SPRITE.DEADEND
			sprite_2d.rotation_degrees = 180
		STATES.ULD:
			sprite_2d.texture = PATH_SPRITE.DEADEND
			sprite_2d.rotation_degrees = 90
		
		STATES.RULD:
			sprite_2d.texture = PATH_SPRITE.WALL

# Single characters for each side (R, UL, ULD etc)
# Separate function to make "update_state" cleaner.
func update_collider_states(sides: String):
	if sides == "EMPTY": return

	if "R" in sides:
		collision_shape_right.set_deferred("disabled", false)
		print("R on")
	else:
		collision_shape_right.set_deferred("disabled", true)

	if "L" in sides:
		collision_shape_left.set_deferred("disabled", false)
		print("L on")
	else:
		collision_shape_left.set_deferred("disabled", true)

	if "U" in sides:
		collision_shape_up.set_deferred("disabled", false)
		print("U on")
	else:
		collision_shape_up.set_deferred("disabled", true)

	if "D" in sides:
		collision_shape_down.set_deferred("disabled", false)
		print("D on")
	else:
		collision_shape_down.set_deferred("disabled", true)


# TEST - mouse interaction for each cell not necessary
func _input(_event: InputEvent) -> void:
	if Input.is_action_just_pressed("ui_click") and _mouse_on:
		random_update()

func random_update() -> void:
		var randint = RandomNumberGenerator.new().randi_range(0, 15)
		update_state(randint)
	
func _on_mouse_entered():
	_mouse_on = true
	scale *= 1.1

func _on_mouse_exited():
	_mouse_on = false
	scale /= 1.1
