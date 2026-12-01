extends BaseAbilityPower
class_name PhysicalAbilityPower

@export var level:int

func GetBaseAttack():
	var stats:Stats = Global.GetParentUnit(self).stats
	return stats.GetStat(StatTypes.Stat.ATK)
	
func GetBaseDefense(target:Unit):
	var stats:Stats = target.stats
	return stats.GetStat(StatTypes.Stat.DEF)
	
func GetPower():
	return level
