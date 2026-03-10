extends Node
var players = []

func end_round():
	players[0].do_move() 
	UIManager.hide_arrow_ui()
	
	#for player in players: #check if all players have next_move saved
		#if player.next_move != null: 
			#call foreach player
	
	
