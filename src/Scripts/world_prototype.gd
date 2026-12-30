extends Node2D

## +1 if right side is a wall. +2 if top side is a wall.
## +4 if left side is a wall. +8 if bottom side is a wall
## (this is a binary based system)
enum STATES {
	EMPTY, R, U, RU, L, RL, UL, RUL,
	D, RD, UD, RUD, LD, RLD, ULD, RULD
}

@export_group("Path")
@export var num_columns: int = 1
@export var num_rows: int = 1

@onready var tile_map_layer: TileMapLayer = $TileMapLayer
@onready var player: Player = $Player

func _ready() -> void:
	for i in range(5):
		await get_tree().create_timer(1.0).timeout
		alter_square(Vector2i(0,i), "R", true)
		alter_square(Vector2i(0, i), "L", false)

## Choose a square at the given coordinates; set specified side to be "on" or "off".
## Note: the side should be defined ONLY by the first letter.
func alter_square(coords: Vector2i, side: String, add_wall: bool) -> void:
	# find current state of cell
	var sq_atlas: Vector2i = tile_map_layer.get_cell_atlas_coords(coords)
	var sq_state: String = int_to_bin4(sq_atlas.x + 8 * sq_atlas.y)
	var new_state: String = ""
	if add_wall: print(add_wall)
	
	# set the new state based on which side to change
	match side:
		"R":
			if add_wall:
				new_state = sq_state.substr(0, 3) + "1"
			else:
				new_state = sq_state.substr(0, 3) + "0"
		"U":
			if add_wall:
				new_state = sq_state.substr(0, 2) + "1" + sq_state[-1]
			else:
				new_state = sq_state.substr(0, 2) + "0" + sq_state[-1]
		"L":
			if add_wall:
				new_state =  sq_state[0] + "1" + sq_state.substr(2, 2)
			else:
				new_state =  sq_state[0] + "0" + sq_state.substr(2, 2)
		"D":
			if add_wall:
				new_state = "1" + sq_state.substr(1, 3)
			else:
				new_state = "0" + sq_state.substr(1, 3)
	
	#print(sq_state + " -> " + new_state)
	var new_state_int: int = new_state.bin_to_int()
	@warning_ignore("integer_division")
	var new_atlas: Vector2i = Vector2i(new_state_int % 8, new_state_int / 8)
	print(new_state_int)
	
	tile_map_layer.set_cell(coords, 2, new_atlas)

## Returns integer value to binary with exactly four characters.
func int_to_bin4(num: int) -> String:
	var bin_string: String = String.num_int64(num, 2)
	var l: int = bin_string.length()
	if l == 0:
		return "0000"
	elif l == 1:
		return "000" + bin_string
	elif l == 2:
		return "00" + bin_string
	elif l == 3:
		return "0" + bin_string
	elif l == 4:
		return bin_string
	else:
		return "0000"


## Randomized Depth-First-Search Algorithm (for determining the path)
## How it works:
## 1. Begins with no paths
## 2. 
func dfs_algorithm() -> void:
	pass

# TEST
func _input(_event: InputEvent) -> void:
	pass
