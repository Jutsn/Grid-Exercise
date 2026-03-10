extends Node2D
var grid_face = preload("res://Prefabs/grid_faces.tscn")
var player_skin = preload("res://Prefabs/player.tscn")
var cells : Array
var cell_tracker: Dictionary
@export var x_size: = 3
@export var y_size: = 3
@export var cell_size: = Vector2(50,50)
@onready var cell_texture_size: = cell_size - Vector2(5,5)
@onready var player_size: = cell_texture_size - Vector2(5,5)
var player
var current_player_cell

func _ready():
	_FillCellsWithVectors()
	_print_grid_texture()
	_create_dictionary()
	_place_player()
#region
func _FillCellsWithVectors():
	for splits in x_size:
		cells.append(Vector2 (splits,0))
	for lines in y_size - 1:
		for split in x_size:
			cells.append(Vector2 (cells[split].x,lines+1))
func _print_grid_texture():
	for cell in cells:
		var middle_point = get_world_coordinate_of_cell(cell)
		var instance = grid_face.instantiate()
		instance.scale = cell_texture_size
		instance.position = middle_point
		add_child(instance)
func _create_dictionary():
	for cell in cells:
		cell_tracker[cell] = false
func _place_player():
	player = player_skin.instantiate()
	player.scale = player_size
	player.position = get_world_coordinate_of_cell(cells[0])
	assign_to_cell(Vector2(0.0, 0.0), player)
	print("player assigned")
	add_child(player)
#endregion
func get_world_coordinate_of_cell(cell):
		var middle_point: Vector2 = cell * cell_size + cell_size/2.0
		return middle_point
func assign_to_cell(cell, obj):
	cell_tracker[cell] =  obj
	obj.save_player_pos(cell)
	print(cell_tracker)
func leave_cell(cell):
	cell_tracker[cell] = false
#region
func check_if_cell_top_is_free(obj_cell):
	var top_cell = obj_cell - Vector2(0.0, 1.0)
	if top_cell in cell_tracker and cell_tracker[top_cell] == false:
		return top_cell
	else: 
		return null
func check_if_cell_bot_is_free(obj_cell):
	var bot_cell = obj_cell + Vector2(0.0, 1.0)
	if bot_cell in cell_tracker and cell_tracker[bot_cell] == false:
		return bot_cell
	else: 
		return null
func check_if_cell_left_is_free(obj_cell):
	var left_cell = obj_cell - Vector2(1.0, 0.0)
	if left_cell in cell_tracker and cell_tracker[left_cell] == false:
		return left_cell
	else: 
		return null
func check_if_cell_right_is_free(obj_cell):
	var right_cell = obj_cell + Vector2(1.0, 0.0)
	if right_cell in cell_tracker and cell_tracker[right_cell] == false:
		return right_cell
	else: 
		return null
func calculate_top_cell():
	var top_cell = current_player_cell - Vector2(0.0, 1.0)
	return top_cell
func calculate_bot_cell():
	var bot_cell = current_player_cell + Vector2(0.0, 1.0)
	return bot_cell
func calculate_left_cell():
	var left_cell = current_player_cell - Vector2(1.0, 0.0)
	return left_cell
func calculate_right_cell():
	var right_cell = current_player_cell + Vector2(1.0, 0.0)
	return right_cell
#endregion
