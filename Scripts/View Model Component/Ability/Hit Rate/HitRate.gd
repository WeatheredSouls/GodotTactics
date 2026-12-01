extends Node
class_name HitRate

var hitIndicator:HitSuccessIndicator
var attacker:Unit

func _ready():
	var battle:BattleController = Global.battleController
	hitIndicator = battle.hitSuccessIndicator
	attacker = Global.GetParentUnit(self)

func Calculate(target:Tile):
	pass

func AutomaticHit(target:Unit)->bool:
	var exc:MatchException = MatchException.new(attacker, target)
	hitIndicator.AutomaticHitCheckNotification.emit(exc)
	return exc.toggle

func AutomaticMiss(target:Unit)->bool:
	var exc:MatchException = MatchException.new(attacker, target)
	hitIndicator.AutomaticMissCheckNotification.emit(exc)
	return exc.toggle

func AdjustForStatusEffects(target:Unit, rate:int)->int:
	var args:Info = Info.new(attacker, target, rate)
	hitIndicator.StatusCheckNotification.emit(args)
	return args.data

func Final(evade:int):
	return 100 - evade

func RollForHit(target:Tile):
	var roll:int = randi_range(0, 100)
	var chance:int = Calculate(target)
	return roll <= chance
