extends Control
@onready var arrow_keys_ui_prefab = preload("res://Prefabs/arrow_buttons.tscn")
@onready var round_keys_ui_prefab = preload("res://Prefabs/round_buttons.tscn")
var arrow_keys_ui
var round_keys_ui

func _ready():
	arrow_keys_ui = arrow_keys_ui_prefab.instantiate()
	round_keys_ui = round_keys_ui_prefab.instantiate()
	add_child(arrow_keys_ui)
	hide_arrow_ui()
	add_child(round_keys_ui)

func show_arrow_ui(obj_pos, player_to_move):
	arrow_keys_ui.choose_player_to_move(player_to_move)
	arrow_keys_ui.position = obj_pos
	arrow_keys_ui.show()
	print("shown")

func hide_arrow_ui():
	arrow_keys_ui.hide()
	print("hidden")

#Button-Inputs in ArrowButtonsUIBehaviour-Script
