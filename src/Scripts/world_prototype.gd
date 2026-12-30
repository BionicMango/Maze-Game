extends Node2D

## +1 if right side is a wall. +2 if top side is a wall.
## +4 if left side is a wall. +8 if bottom side is a wall
## (this is a binary based system)
enum STATES {
	EMPTY,
	R,
	U, RU,
	L, RL, UL, RUL,
	D, RD, UD, RUD, LD, RLD, ULD, RULD
}

@export_group("Path")
@export var num_columns: int = 1
@export var num_rows: int = 1

@onready var tile_map_layer: TileMapLayer = $TileMapLayer
@onready var player: Player = $Player

#func _ready() -> void:
	#make_grid()

## Choose a square at the given coordinates; set specified side to be "on" or "off".
func alter_square(coords: Vector2i, side: String, set_state: bool) -> void:
	# find current state of cell
	var sq_atlas: Vector2 = tile_map_layer.get_cell_atlas_coords(coords)
	var sq_state: int = sq_atlas.y * 8 + sq_atlas.x
	var sq_state_str: String = STATES.keys()[sq_state]
	print(sq_state)
	return
	# set side state

## Randomized Depth-First-Search Algorithm (for determining the path)
## How it works:
## 1. Begins with no paths
## 2. 
func dfs_algorithm() -> void:
	pass

# TEST
func _input(_event: InputEvent) -> void:
	pass
