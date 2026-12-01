extends BaseAbilityPower
class_name WeaponAbilityPower

func GetBaseAttack():
	var stats:Stats = Global.GetParentUnit(self).stats
	return stats.GetStat(StatTypes.Stat.ATK)
	
func GetBaseDefense(target:Unit):
	var stats:Stats = target.get_node("Stats")
	return stats.GetStat(StatTypes.Stat.DEF)
	
func GetPower():
	var power:int = PowerFromEquippedWeapon()
	return power if power > 0 else UnarmedPower()
	
func PowerFromEquippedWeapon():
	var power = 0
	var eq:Equipment = Global.GetParentUnit(self).equipment
	var item:Equippable = eq.GetItem(EquipSlots.Slot.PRIMARY)
	var features:Array[StatModifierFeature] = Global.GetChildrenOfType(item, StatModifierFeature)
	
	for feature in features:
		if feature.type == StatTypes.Stat.ATK:
			power = power + feature.amount
	return power
	
func UnarmedPower():
	var job:Job = Global.GetParentUnit(self).job
	for i in job.statOrder.size():
		if job.statOrder[i] == StatTypes.Stat.ATK:
			return job.baseStats[i]
	return 0
