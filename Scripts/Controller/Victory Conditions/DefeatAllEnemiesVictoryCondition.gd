extends BaseVictoryCondition
class_name DefeatAllEnemiesVictoryCondition

func CheckForGameOver():
	super()
	if(victor == AllianceType.Alliances.None && PartyDefeated(AllianceType.Alliances.Enemy)):
		_victor = AllianceType.Alliances.Hero
