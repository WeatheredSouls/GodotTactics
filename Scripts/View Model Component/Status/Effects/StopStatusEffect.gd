extends StatusEffect
class_name StopStatusEffect

var myStats:Stats
var hitIndicator:HitSuccessIndicator

func _enter_tree():
	myStats = Global.GetParentUnit(self).stats
	if myStats:
		myStats.WillChangeNotification(StatTypes.Stat.CTR).connect(OnCounterWillChange)
	
	hitIndicator = Global.battleController.hitSuccessIndicator
	if hitIndicator:
		hitIndicator.AutomaticHitCheckNotification.connect(OnAutomaticHitCheck)
		
func _exit_tree():
	myStats.WillChangeNotification(StatTypes.Stat.CTR).disconnect(OnCounterWillChange)

func OnCounterWillChange(sender:Stats, exc:ValueChangeException):
	exc.FlipToggle()

func OnAutomaticHitCheck(exc:MatchException):
	var _owner:Unit = Global.GetParentUnit(self)
	if _owner == exc.target:
		exc.FlipToggle()

func GetParentUnit(node:Node):
	var parent = node.get_parent()
	if parent == null:
		return null
	if parent is Unit:
		return parent
	return GetParentUnit(parent)
