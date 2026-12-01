extends Node
class_name AutoStatusController

func _enter_tree():
	Global.battleController.unitAdded.connect(UnitAdded)
	Global.battleController.unitRemoved.connect(UnitAdded)

func _exit_tree():
	Global.battleController.unitAdded.disconnect(UnitAdded)
	Global.battleController.unitRemoved.disconnect(UnitAdded)

func UnitAdded(unit:Unit):
	unit.stats.DidChangeNotification(StatTypes.Stat.HP).connect(OnHPDidChangeNotification)

func UnitRemoved(unit:Unit):
	unit.stats.DidChangeNotification(StatTypes.Stat.HP).disconnect(OnHPDidChangeNotification)

func OnHPDidChangeNotification(stats:Stats, oldValue:int):
	var status:Status = Global.GetParentUnit(stats).status
	if(stats.GetStat(StatTypes.Stat.HP) == 0):
		var condition:StatComparisonCondition
		condition = status.Add(KnockOutStatusEffect, StatComparisonCondition, "Knockout Status Effect", "Stat Comparison Condition")
		condition.Setup(StatTypes.Stat.HP, 0, condition.EqualTo)
