extends BaseVictoryCondition
class_name DefeatTargetVictoryCondition

var target:Unit

func CheckForGameOver():
	super()
	if(victor == AllianceType.Alliances.None && IsDeafeated(target)):
		_victor = AllianceType.Alliances.Hero
