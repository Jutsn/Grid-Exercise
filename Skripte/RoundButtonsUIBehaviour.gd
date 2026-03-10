extends Control
# end round only when mouse is still over the button when click is released
func _on_round_end_button_up() -> void:
	GameManager.end_round()
