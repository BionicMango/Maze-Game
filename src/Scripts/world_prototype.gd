extends Node2D

# EXPORTED VARIABLES
@export_group("Path")
@export var num_columns: int = 1
@export var num_rows: int = 1

@onready var tile_map_layer: TileMapLayer = $TileMapLayer
@onready var player: Player = $Player

#func _ready() -> void:
	#make_grid()

func alter_square(sqnum: int) -> void:
	print(sqnum)

## Randomized Depth-First-Search Algorithm (for determining the path)
## How it works:
## 1. Begins with no paths
## 2. 
func dfs_algorithm() -> void:
	pass

# TEST
func _input(_event: InputEvent) -> void:
	pass
