extends Sprite2D
var current_player_cell : Vector2i
var next_move
@onready var HexGridManager = get_node("/root/Node2D/HexGrid")
#region move functions
func move_top_left():
	var free_topleft_cell = HexGridManager.check_if_cell_topleft_is_free(current_player_cell)
	if  free_topleft_cell != null:
		HexGridManager.leave_cell(current_player_cell)
		HexGridManager.assign_to_cell(free_topleft_cell, self)
		position = HexGridManager.map_to_local(free_topleft_cell)
func move_left():
	var free_left_cell = HexGridManager.check_if_cell_left_is_free(current_player_cell)
	if  free_left_cell != null:
		HexGridManager.leave_cell(current_player_cell)
		HexGridManager.assign_to_cell(free_left_cell, self)
		position = HexGridManager.map_to_local(free_left_cell)
func move_bot_left():
	var free_botleft_cell = HexGridManager.check_if_cell_botleft_is_free(current_player_cell)
	if  free_botleft_cell != null:
		HexGridManager.leave_cell(current_player_cell)
		HexGridManager.assign_to_cell(free_botleft_cell, self)
		position = HexGridManager.map_to_local(free_botleft_cell)
func move_top_right():
	var free_topright_cell = HexGridManager.check_if_cell_topright_is_free(current_player_cell)
	if  free_topright_cell != null:
		HexGridManager.leave_cell(current_player_cell)
		HexGridManager.assign_to_cell(free_topright_cell, self)
		position = HexGridManager.map_to_local(free_topright_cell)
func move_right():
	var free_right_cell = HexGridManager.check_if_cell_right_is_free(current_player_cell)
	if  free_right_cell != null:
		HexGridManager.leave_cell(current_player_cell)
		HexGridManager.assign_to_cell(free_right_cell, self)
		position = HexGridManager.map_to_local(free_right_cell)
func move_bot_right():
	var free_botright_cell = HexGridManager.check_if_cell_botright_is_free(current_player_cell)
	if  free_botright_cell != null:
		HexGridManager.leave_cell(current_player_cell)
		HexGridManager.assign_to_cell(free_botright_cell, self)
		position = HexGridManager.map_to_local(free_botright_cell)
		
#save current grid cell seperately to use it for the assign and leave functions
func save_player_pos(cell): 
	current_player_cell = cell
#endregion

#region save and execute functions for movement selection
func save_next_move(move_func_ref):
	next_move = move_func_ref
func do_move():
	if next_move != null:
		next_move.call()
	next_move = null
	#endregion
