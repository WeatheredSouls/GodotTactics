extends Node
class_name BattleController

signal unitAdded(unit:Unit)
signal unitRemoved(unit:Unit)

@export var board: BoardCreator
@export var inputController: InputController
@export var cameraController: CameraController
@export var conversationController: ConversationController

@export var stateMachine: StateMachine
@export var startState: State

@export var abilityMenuPanelController:AbilityMenuPanelController
@export var statPanelController:StatPanelController

@export var turnOrderController:TurnOrderController
@export var hitSuccessIndicator:HitSuccessIndicator

@export var autoStatusController:AutoStatusController
@export var victoryCondition:BaseVictoryCondition

var turn:Turn = Turn.new()
var units:Array[Unit]:
	get:
		return _units
var _units:Array[Unit] = []

var facingIndicator:FacingIndicator:
	get:
		return board.facingIndicator

func AddUnit(unit:Unit):
	_units.append(unit)
	unitAdded.emit(unit)

func RemoveUnit(unit:Unit):
	if _units.has(unit):
		unitRemoved.emit(unit)
		_units.erase(unit)
		unit.queue_free()

var currentTile:Tile: 
	get: return board.GetTile(board.pos)

func _init():
	Global.battleController = self

func _ready():
	stateMachine.ChangeState(startState)
