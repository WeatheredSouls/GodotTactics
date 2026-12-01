extends BaseAbilityPower
class_name MagicalAbilityPower

@export var level:int

func GetBaseAttack():
	var stats:Stats = Global.GetParentUnit(self).stats
	return stats.GetStat(StatTypes.Stat.MAT)
	
func GetBaseDefense(target:Unit):
	var stats:Stats = target.stats
	return stats.GetStat(StatTypes.Stat.MDF)
	
func GetPower():
	return level
