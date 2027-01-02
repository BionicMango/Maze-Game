extends Node2D

## +1 if right side is a wall. +2 if top side is a wall.
## +4 if left side is a wall. +8 if bottom side is a wall
## (this is a binary based system)
enum STATES {
	EMPTY, R, U, RU, L, RL, UL, RUL,
	D, RD, UD, RUD, LD, RLD, ULD, RULD
}

## How "concentrated" the grid is; 1 means a 16x9 grid, 2 means a 32x18 grid,
## 3 means a 48x27 grid, etc.
@export var maze_size: int = 1

@onready var tile_map_layer: TileMapLayer = $TileMapLayer
@onready var player: Player = $Player
@onready var maze_grid_size: Vector2 = maze_size * Vector2(16, 9)
@onready var maze_rect: Rect2 = Rect2(Vector2.ZERO, maze_grid_size)
@onready var visited: Array[Vector2i] = []

# TEST
@onready var algorithm_marker: Sprite2D = $AlgorithmMarker

## Remove neighbor cells if NOT in maze_rect (i.e. outside bounds)
func _ready() -> void:
	# float() to avoid integer divison
	tile_map_layer.scale = (9 / float(maze_size)) * Vector2(1, 1)
	print(maze_rect.end)
	dfs_backtracker(Vector2.ZERO)

## Choose a square at the given coordinates; set specified side to be "on" or "off".
## Note: the side should be defined ONLY by the first letter.
func alter_square(coords: Vector2i, side: String, add_wall: bool) -> void:
	# find current state of cell
	var sq_atlas: Vector2i = tile_map_layer.get_cell_atlas_coords(coords)
	var sq_state: String = int_to_bin4(sq_atlas.x + 8 * sq_atlas.y)
	var new_state: String = ""
	
	# set the new state based on which side to change
	match side:
		"R": # xxxR
			if add_wall:
				new_state = sq_state.substr(0, 3) + "1"
			else:
				new_state = sq_state.substr(0, 3) + "0"
		"U": # xxUx
			if add_wall:
				new_state = sq_state.substr(0, 2) + "1" + sq_state[-1]
			else:
				new_state = sq_state.substr(0, 2) + "0" + sq_state[-1]
		"L": # xLxx
			if add_wall:
				new_state =  sq_state[0] + "1" + sq_state.substr(2, 2)
			else:
				new_state =  sq_state[0] + "0" + sq_state.substr(2, 2)
		"D": # Dxxx
			if add_wall:
				new_state = "1" + sq_state.substr(1, 3)
			else:
				new_state = "0" + sq_state.substr(1, 3)
	
	# convert the 1s and 0s into an integer (matches both enum & tileset atlas)
	var new_state_int: int = new_state.bin_to_int()
	@warning_ignore("integer_division")
	var new_atlas: Vector2i = Vector2i(new_state_int % 8, new_state_int / 8)
	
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

## Randomized Depth-First-Search Algorithm (for determining the path).
## Begins with no paths w/ top-left cell (current cell) marked as visited.
## While there are unvisited cells:
## 1. Randomly select UNVISITED neighbor
## 2. Mark current cell as "visited"
## 3. Remove wall between current cell and neighbor cell
## 4. Make chosen cell the current cell and repeat
## If there are no unvisited neighbors:
## 1. "Pop" the last cell and make it the current cell (i.e. backtrack)
func dfs_backtracker(cell: Vector2i) -> void:
	visited.append(cell)
	## Cells in the spanning tree's branch, used for backtracking when needed
	var stack: Array[Vector2i] = []
	
	## Array to store which walls to remove for both current cell AND next cell
	var dir: Array[String] = []
	
	# Retrieve neighbors & choose random neighbor
	var neighbor_cells: Array[Vector2i] = tile_map_layer.get_surrounding_cells(cell)
	neighbor_cells.shuffle() # randomize order
	
	# Loop through all cells within the maze
	for cell_i in neighbor_cells:
		if cell_i in visited: continue
		if not maze_rect.has_point(cell_i): continue
		stack.append(cell)
	
		# Toggle walls based on relative positions of neighboring cells
		if (cell_i - cell).x == 1: dir = ["R","L"]
		elif (cell_i - cell).x == -1: dir = ["L", "R"]
		elif (cell_i - cell).y == 1: dir = ["D", "U"]
		elif (cell_i - cell).y == -1: dir = ["U", "D"]
		alter_square(cell, dir[0], false)
		alter_square(cell_i, dir[1], false)
		print("Current cell: ", cell_i, "\tStack: ", stack)
		
		# Debugging
		algorithm_marker.global_position = Vector2i(36, 36) + 72 * cell_i
		#await get_tree().create_timer(0.1).timeout
		
		dfs_backtracker(cell_i)
	
	if stack.is_empty(): return
	dfs_backtracker(stack.pop_back())

func def2(cell: Vector2i) -> void:
	visited.append(cell)
	
	## What the next cell should be (if the chosen cell is unedited, then
	## it will be out of range, and thus algorithm should backtrack)
	var chosen_cell: Vector2i = Vector2i(-100, -100)
	
	## Cells in the spanning tree's branch, used for backtracking when needed
	var stack: Array[Vector2i] = []
	
	## Array to store which walls to remove for both current cell AND next cell
	var chosen_cell_dir: Array[String] = []
	
	# Retrieve neighbors & choose random neighbor
	var neighbor_cells: Array[Vector2i] = tile_map_layer.get_surrounding_cells(cell)
	neighbor_cells.shuffle() # randomize order
	# Checking which cells have been visited AND not outside the maze
	for cell_i in neighbor_cells:
		if cell_i in visited or not maze_rect.has_point(cell_i): continue
		chosen_cell = neighbor_cells[0]
	print("Current Cell: ", cell,
	"\tNeighbor cells: ", neighbor_cells,
	"\tChosen cell: ", chosen_cell)
	print(maze_rect.has_point(chosen_cell))
	
	if (chosen_cell - cell).x == 1: chosen_cell_dir = ["R","L"]
	elif (chosen_cell - cell).x == -1: chosen_cell_dir = ["L", "R"]
	elif (chosen_cell - cell).y == 1: chosen_cell_dir = ["D", "U"]
	elif (chosen_cell - cell).y == -1: chosen_cell_dir = ["U", "D"]
	elif not stack.is_empty(): chosen_cell = stack.pop_back()
		# i.e. chosen_cell is still at (-100, -100) and thus empty;
		# pop most recent cell and make it the chosen cell
	else: return
	
	if not chosen_cell_dir.is_empty():
		# alter both the current cell and new cell's sides
		alter_square(cell, chosen_cell_dir[0], false)
		alter_square(chosen_cell, chosen_cell_dir[1], false)
		
		# only update stack if NOT backtracking
		stack.append(cell)
	
	# Debugging
	#if not stack.is_empty(): print(chosen_cell)
	algorithm_marker.global_position = Vector2i(36, 36) + 72 * chosen_cell
	await get_tree().create_timer(0.1).timeout

	def2(chosen_cell)

# TEST
func _input(_event: InputEvent) -> void:
	pass
