extends Node
class_name AbilityArea

var rangeH:int:
	get:
		return _GetRange().horizontal
		
var rangeMinH:int:
	get:
		return _GetRange().minH
		
var rangeV:int:
	get:
		return _GetRange().vertical

func _GetRange():
	var range:AbilityRange = Global.GetChildOfType(self.get_parent(), AbilityRange)
	return range

func GetTilesInArea(board:BoardCreator, pos:Vector2i):
	pass
