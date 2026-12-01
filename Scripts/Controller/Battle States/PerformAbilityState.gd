extends BattleState

@export var endFacingState:BattleState
@export var commandSelectionState:BattleState
@export var cutSceneState:BattleState
@export var selectUnitState:BattleState

func Enter():
	super()
	turn.hasUnitActed = true
	if(turn.hasUnitMoved):
		turn.lockMove = true
	await Animate()

func Animate():
	#TODO play animations, etc
	
	ApplyAbility()
	if IsBattleOver():
		_owner.stateMachine.ChangeState(cutSceneState)
	elif !UnitHasControl():
		_owner.stateMachine.ChangeState(selectUnitState)
	elif(turn.hasUnitMoved):
		_owner.stateMachine.ChangeState(endFacingState)
	else:
		_owner.stateMachine.ChangeState(commandSelectionState)

func ApplyAbility():
	turn.ability.Perform(turn.targets)

func UnitHasControl():
	return Global.GetChildOfType(turn.actor.status, KnockOutStatusEffect) == null
