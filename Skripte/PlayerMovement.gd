extends Sprite2D
var current_player_cell : Vector2

func _process(_delta):
	if Input.is_action_just_pressed("Rechts"):
		var free_right_cell = GridManager.check_if_cell_right_is_free(current_player_cell)
		if  free_right_cell != null:
			GridManager.leave_cell(current_player_cell)
			GridManager.assign_to_cell(free_right_cell, self)
			position = GridManager.get_world_coordinate_of_cell(free_right_cell)
	if Input.is_action_just_pressed("Links"):
		var free_left_cell = GridManager.check_if_cell_left_is_free(current_player_cell)
		if  free_left_cell != null:
			GridManager.leave_cell(current_player_cell)
			GridManager.assign_to_cell(free_left_cell, self)
			position = GridManager.get_world_coordinate_of_cell(free_left_cell)
	if Input.is_action_just_pressed("Unten"):
		var free_bot_cell = GridManager.check_if_cell_bot_is_free(current_player_cell)
		if  free_bot_cell != null:
			GridManager.leave_cell(current_player_cell)
			GridManager.assign_to_cell(free_bot_cell, self)
			position = GridManager.get_world_coordinate_of_cell(free_bot_cell)
	if Input.is_action_just_pressed("Oben"):
		var free_top_cell = GridManager.check_if_cell_top_is_free(current_player_cell)
		if  free_top_cell != null:
			GridManager.leave_cell(current_player_cell)
			GridManager.assign_to_cell(free_top_cell, self)
			position = GridManager.get_world_coordinate_of_cell(free_top_cell)

func save_player_pos(cell):
	current_player_cell = cell
	print("player_saved_cell =" + str(cell))
