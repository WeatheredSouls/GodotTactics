extends StatusEffect
class_name PoisonStatusEffect

var unit:Unit
var turnController

func _enter_tree():
	turnController = Global.battleController.turnOrderController
	unit = Global.GetParentUnit(self)
	if unit:
		turnController.TurnBeganNotification(unit).connect(OnNewTurn)
		
func _exit_tree():
	turnController.TurnBeganNotification(unit).disconnect(OnNewTurn)

func OnNewTurn():
	var s:Stats = unit.stats
	var currentHP:int = s.GetStat(StatTypes.Stat.HP)
	var maxHP:int = s.GetStat(StatTypes.Stat.MHP)
	var reduce:int = min(currentHP, floori(maxHP * 0.1))
	s.SetStat(StatTypes.Stat.HP, (currentHP - reduce), false)
