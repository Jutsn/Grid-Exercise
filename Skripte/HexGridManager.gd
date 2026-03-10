extends TileMapLayer

var player_skin = preload("res://Prefabs/player.tscn")
@onready var tilemap: TileMapLayer = self  # dein TileMapLayer in der Szene

var used_cells: Array
var cell_tracker: Dictionary = {}
var player

func _ready():
	_create_dictionary()
	_place_player()
	_give_game_manager_player_list()

#region Level preparation
func _create_dictionary():
	used_cells = tilemap.get_used_cells()
	for cell in used_cells:
		cell_tracker[cell] = null

func _place_player():
	player = player_skin.instantiate()
	var start_cell = Vector2i(0,0)
	player.position = tilemap.map_to_local(start_cell)
	add_child(player)
	assign_to_cell(start_cell, player)

func _give_game_manager_player_list():
	GameManager.players.append(player)
#endregion

func assign_to_cell(cell: Vector2i, obj):
	cell_tracker[cell] = obj
	obj.save_player_pos(cell)

func leave_cell(cell: Vector2i):
	cell_tracker[cell] = null
	

#region movement check (cell free?)
func check_if_cell_topright_is_free(obj_cell):
	var topright_cell
	if (obj_cell.y % 2 == 0): #wenn Y even
		topright_cell = obj_cell + Vector2i(0, -1)
	else:
		topright_cell = obj_cell + Vector2i(1, -1)
	if topright_cell in cell_tracker and cell_tracker[topright_cell] == null:
		return topright_cell
	return null
func check_if_cell_right_is_free(obj_cell):
	var right_cell = obj_cell + Vector2i(1, 0)
	if right_cell in cell_tracker and cell_tracker[right_cell] == null:
		return right_cell
	return null
func check_if_cell_botright_is_free(obj_cell):
	var botright_cell
	if (obj_cell.y % 2 == 0): #wenn Y even
		botright_cell = obj_cell + Vector2i(0, 1)
	else:
		botright_cell = obj_cell + Vector2i(1, 1)
	if botright_cell in cell_tracker and cell_tracker[botright_cell] == null:
		return botright_cell
	return null
func check_if_cell_topleft_is_free(obj_cell):
	var topleft_cell
	if (obj_cell.y % 2 == 0): #wenn Y even
		topleft_cell = obj_cell + Vector2i(-1, -1)
	else:
		topleft_cell = obj_cell + Vector2i(0, -1)
	if topleft_cell in cell_tracker and cell_tracker[topleft_cell] == null:
		return topleft_cell
	return null
func check_if_cell_left_is_free(obj_cell):
	var left_cell = obj_cell + Vector2i(-1, 0)
	if left_cell in cell_tracker and cell_tracker[left_cell] == null:
		return left_cell
	return null
func check_if_cell_botleft_is_free(obj_cell):
	var botleft_cell
	if (obj_cell.y % 2 == 0): #wenn Y even
		botleft_cell = obj_cell + Vector2i(-1, 1)
	else:
		botleft_cell = obj_cell + Vector2i(0, 1)
	if botleft_cell in cell_tracker and cell_tracker[botleft_cell] == null:
		return botleft_cell
	return null
#endregion

#detect mouse clicks on grid and set movement-arrows to the hex if a player-character stands on it
func _unhandled_input(event):
	if event is InputEventMouseButton:
		if event.is_action_pressed("lmb"):
			var click_pos = get_global_mouse_position()
			var clicked_hex = tilemap.local_to_map(click_pos)
			if clicked_hex in cell_tracker and cell_tracker[clicked_hex] != null:
				var obj = cell_tracker[clicked_hex]
				UIManager.show_arrow_ui(map_to_local(clicked_hex), obj)
			elif clicked_hex in cell_tracker and cell_tracker[clicked_hex] == null:
				UIManager.hide_arrow_ui()
		if event.is_action_pressed("rmb"):
			UIManager.hide_arrow_ui()
			
