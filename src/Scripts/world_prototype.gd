extends Node2D

# EXPORTED VARIABLES
@export_group("Path")
@export var square = preload("uid://c5xdnhlc8m8fc")
@export var num_columns: int = 1
@export var num_rows: int = 1

var path_ids: Dictionary[Vector2, GridSquare]
var startup_time: float = 0.0
@onready var path_start: GridSquare = $Grid/PathStart


func _init() -> void:
	print(Time.get_ticks_msec())
	startup_time -= Time.get_ticks_msec()

func _ready() -> void:
	make_grid()
	print(Time.get_ticks_msec())
	startup_time += Time.get_ticks_msec()
	print(startup_time)


## Creates new square and adds it to scene.
## Grid position is defined by (col number, row number)
func make_square(grid_pos: Vector2) -> void:
	# Make new square and add it to tree
	var new_square: GridSquare = square.instantiate()
	get_tree().current_scene.add_child(new_square)
	
	# Initialize square position, size & state
	new_square.scale = path_start.scale
	new_square.global_position = new_square.PATH_SIZE * new_square.scale * grid_pos
	new_square.state = new_square.STATES.EMPTY
	
	# add to list of ids
	path_ids[grid_pos] = new_square

## Creates the path/wall grid based on no. columns/rows and viewport size
## Note: all squares are given a "number" and states set to WALL
func make_grid() -> void:
	var viewport_size: Vector2 = get_viewport().size
	print(viewport_size)
	
	# size of square = viewport size / number of squares
	# and dividing by original size to figure out the scale "multiplier"
	path_start.scale.x = viewport_size.x/(num_columns * path_start.PATH_SIZE.x)
	path_start.scale.y = viewport_size.y/(num_rows * path_start.PATH_SIZE.y)
	print(path_start.scale)
	
	var col: int = 0
	var row: int = 0
	for i in range(num_columns * num_rows):
		@warning_ignore("integer_division")
		col = i / num_columns
		row = i % num_columns # rounds down to integer
		make_square(Vector2(row, col))

## Randomized Depth-First-Search Algorithm (for determining the path)
## How it works:
## 1. 
func dfs_algorithm() -> void:
	pass

# TEST
func _input(_event: InputEvent) -> void:
	if Input.is_action_pressed("ui_accept"):
		var random_num: int = RandomNumberGenerator.new().randi_range(0, num_rows*num_columns-1)
		var col: int = random_num / num_columns
		var row: int = random_num % num_columns
		path_ids[Vector2(row, col)].random_update()
		print(Vector2(row, col))
