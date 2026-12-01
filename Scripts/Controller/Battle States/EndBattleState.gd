extends BattleState

func Enter():
	super()
	get_tree().reload_current_scene()
	#get_tree().change_scene_to_file("res://Scenes/Battle.tscn")
