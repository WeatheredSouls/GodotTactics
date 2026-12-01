extends StatusEffect
class_name KnockOutStatusEffect

var unit: Unit:
	get:
		return Global.GetParentUnit(self)
var stats:Stats:
	get:
		return Global.GetParentUnit(self).stats

var turnController:TurnOrderController

func _enter_tree():
	unit.scale = Vector3(0.75, 0.1, 0.75)
	
	if stats:
		stats.WillChangeNotification(StatTypes.Stat.CTR).connect(OnStatCounterWillChange)
	
	turnController = Global.battleController.turnOrderController	
	turnController.turnCheckNotification.connect(OnTurnCheck)

func _exit_tree():
	unit.scale = Vector3.ONE
	stats.WillChangeNotification(StatTypes.Stat.CTR).disconnect(OnStatCounterWillChange)
	turnController.turnCheckNotification.disconnect(OnTurnCheck)

func OnTurnCheck(target:Unit, exc:BaseException):
	if unit == target:
		if exc.defaultToggle == true:
			exc.FlipToggle()

func OnStatCounterWillChange(sender:Stats, vce:ValueChangeException):
	if unit == sender.get_parent():
		if vce._toValue > vce._fromValue:
			vce.FlipToggle()
