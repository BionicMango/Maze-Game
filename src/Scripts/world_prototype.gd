extends Node2D

# EXPORTED VARIABLES
@export_group("Path")
@export var square = preload("uid://c5xdnhlc8m8fc")
@export var num_columns: int = 1
@export var num_rows: int = 1

var path_squares_list: Array[Node2D]

@onready var path_start: StaticBody2D = $Grid/PathStart

func _ready() -> void:
	var viewport_size: Vector2 = get_viewport().size
	print(viewport_size)
	
	# size of square = viewport size / number of squares
	# and dividing by original size to figure out the scale "multiplier"
	path_start.scale.x = viewport_size.x/(num_columns * path_start.PATH_SIZE.x)
	path_start.scale.y = viewport_size.y/(num_rows * path_start.PATH_SIZE.y)
	print(path_start.scale)
	
	make_grid()

func _process(_delta: float) -> void:
	pass

## Creates new square and adds it to scene.
## Grid position is defined by (col number, row number)
func make_square(grid_pos: Vector2, square_name: String) -> void:
	# Make new square and add it to tree
	var new_square = square.instantiate()
	get_tree().current_scene.add_child(new_square)
	
	# Initialize square position, size & state
	new_square.scale = path_start.scale
	new_square.global_position = new_square.PATH_SIZE * new_square.scale * grid_pos
	new_square.state = new_square.states.WALL

## Creates the path/wall grid based on no. columns/rows and viewport size
## Note: all squares are given a "number" and states set to WALL
func make_grid() -> void:
	var col: int = 0
	var row: int = 0
	for i in range(num_columns * num_rows):
		col = i % num_columns
		row = i / num_columns # rounds down to integer
		var square_name: String = "square" + str(i)
		make_square(Vector2(col, row), square_name)

## Algorithm that chooses which squares to turn into a "path"
## i.e. makes the maze that you have to traverse.
func create_path() -> void:
	pass
