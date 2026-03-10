extends Control
var player_to_move
var move_to_do

func choose_player_to_move(player):
	player_to_move = player

#region button events
func _on_button_top_left_up() -> void:
	move_to_do = Callable(player_to_move, "move_top_left")
	player_to_move.save_next_move(move_to_do)
	UIManager.hide_arrow_ui()
	
func _on_button_left_up() -> void:
	move_to_do = Callable (player_to_move, "move_left")
	player_to_move.save_next_move(move_to_do)
	UIManager.hide_arrow_ui()
	
func _on_button_bot_left_up() -> void:
	move_to_do = Callable(player_to_move, "move_bot_left")
	player_to_move.save_next_move(move_to_do)
	UIManager.hide_arrow_ui()
	
func _on_button_top_right_up() -> void:
	move_to_do = Callable(player_to_move, "move_top_right")
	player_to_move.save_next_move(move_to_do)
	UIManager.hide_arrow_ui()
	
func _on_button_right_up() -> void:
	move_to_do = Callable(player_to_move, "move_right")
	player_to_move.save_next_move(move_to_do)
	UIManager.hide_arrow_ui()
	
func _on_button_bot_right_up() -> void:
	move_to_do = Callable(player_to_move, "move_bot_right")
	player_to_move.save_next_move(move_to_do)
	UIManager.hide_arrow_ui()
#endregion
