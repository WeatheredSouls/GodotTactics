extends StatusCondition
class_name StatComparisonCondition

var type:StatTypes.Stat
var value:int
var condition:Callable
var stats:Stats

func _ready():
	stats = Global.GetParentUnit(self).stats
	
func Setup(type:StatTypes.Stat, value:int, condition:Callable):
	self.type = type
	self.value = value
	self.condition = condition
	stats.DidChangeNotification(type).connect(OnStatChanged)

func EqualTo ():
	return stats.GetStat(type) == value

func LessThan ():
	return stats.GetStat(type) < value

func LessThanOrEqualTo ():
	return stats.GetStat(type) <= value

func GreaterThan ():
	return stats.GetStat(type) > value

func GreaterThanOrEqualTo ():
	return stats.GetStat(type) >= value

func OnStatChanged(sender:Stats, oldValue:int):
	if condition != null && !condition.call():
		Remove()
