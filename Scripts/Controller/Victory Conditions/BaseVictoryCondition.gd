extends Node
class_name BaseVictoryCondition

var battle:BattleController
var victor:AllianceType.Alliances:
	get:
		return _victor
	
var _victor:AllianceType.Alliances = AllianceType.Alliances.None

func _enter_tree():
	battle = Global.battleController
	if battle.units.size() > 0:
		for unit in battle.units:
			UnitAdded(unit)
		
	battle.unitAdded.connect(UnitAdded)
	battle.unitRemoved.connect(UnitAdded)

func _exit_tree():
	battle.unitAdded.disconnect(UnitAdded)
	battle.unitRemoved.disconnect(UnitAdded)

func UnitAdded(unit:Unit):
	unit.stats.DidChangeNotification(StatTypes.Stat.HP).connect(OnHPDidChangeNotification)

func UnitRemoved(unit:Unit):
	unit.stats.DidChangeNotification(StatTypes.Stat.HP).disconnect(OnHPDidChangeNotification)

func OnHPDidChangeNotification(stats:Stats, oldValue:int):
	CheckForGameOver()
	
func CheckForGameOver():
	if(PartyDefeated(AllianceType.Alliances.Hero)):
		_victor = AllianceType.Alliances.Enemy
		
func PartyDefeated(type:AllianceType.Alliances):
	for unit in battle.units:
		var alliance = unit.alliance
		if alliance == null:
			print("Alliance Null")
			continue
		if(alliance.type == type && !IsDeafeated(unit)):
			return false
	return true		
		
func IsDeafeated(unit:Unit):
	if unit.health:
		return unit.health.minHP == unit.health.HP
	
	return unit.stats.GetStat(StatTypes.Stat.HP) == 0
