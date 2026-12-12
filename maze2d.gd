@tool
extends TileMapLayer

signal generated(tilemap: TileMapLayer)

var maze_width: int = 23
var maze_height: int = 13
var maze: Array = [] # empty maze of all walls
var cells: Array = [] # cells we're tracking


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	gen()


func gen():
	for i in range(maze_width): # go across
		maze.push_back([])
		for j in range(maze_height): # go down
			maze[i].push_back(true) # true=wall

	# start in a random spot
	add_cell(randi_range(2,maze_width-2),randi_range(2,maze_height-2))
	maze[cells[0].x][cells[0].y] = false
	carve()
	set_map_tiles()

	generated.emit(self)


func carve():
	# easy math to calculate
	# neighboring cells and
	# cells opposite the one
	# we're working with
	var dx = [-2,2,0,0]
	var dy = [0,0,-2,2]
#	var op = [2,-2,2,-2]

	# if the cell list isn't empty
	while (cells.size() > 0): 
		var cell = cells[cells.size() - 1] # get the last cell in the list

		# get a random list of dirs
		var dirs := [0,1,2,3]
		dirs.shuffle()
			
		# check each direction
		for d in dirs:
			# get the cell in that dir
			var next_x = cell.x + dx[d]
			var next_y = cell.y + dy[d]
				
			# if that cell is uncarved 
			# and not an edge wall
			if (
				next_x>=1
				and next_x<=maze_width-2
				and next_y>=1
				and next_y<=maze_height-2
				and maze[next_x][next_y]
			):    
				# carve a path in that dir
				maze[cell.x+(dx[d]/2)][cell.y+(dy[d]/2)] = false
				maze[next_x][next_y] = false
				# new cell goes on the list
				add_cell(next_x,next_y)
				# if we found and carved a
				# new path, we're good. no
				# need to check other dirs
				break

				# if we checked that dir
				# and couldn't use that dir,
				# take the dir off the list
				# and check the next dir
				dirs.erase(d)

			cells.erase(cell)


func add_cell(x,y):
	cells.push_back(Vector2i(x,y))


func set_map_tiles():
	# maze border
	for i in range(maze_width): # top/bottom
		set_cell_tile(i,0,1)
		set_cell_tile(i,maze_height-1,1) 
	for j in range(maze_height): # left/right
		set_cell_tile(0,j,1)
		set_cell_tile(maze_width-1,j,1)
	
	# maze tiles
	for i in range(maze_width):
		for j in range(maze_height):
			if (maze[i][j]):
				set_cell_tile(i,j,0)
			else:
				set_cell_tile(i,j,1)


func set_cell_tile(x, y, i):
	set_cell(Vector2(x, y), 1, Vector2(i, 0))
