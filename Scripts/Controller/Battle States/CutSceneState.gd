extends BattleState

@export var selectUnitState: State
@export var endBattleState: State
var data: ConversationData

func AddListeners():
	super()
	_owner.conversationController.completeEvent.connect(OnCompleteConversation)

func RemoveListeners():
	super()
	_owner.conversationController.completeEvent.disconnect(OnCompleteConversation)

func Enter():
	super()
	
	if IsBattleOver():
		if DidPlayerWin():
			data = load("res://Data/Conversations/OutroSceneWin.tres")
		else:
			data = load("res://Data/Conversations/OutroSceneLose.tres")
	else:
		data = load("res://Data/Conversations/IntroScene2.tres")
	_owner.conversationController.Show(data)

func OnFire(e:int):
	super(e)
	_owner.conversationController.Next()
	
func OnCompleteConversation():
	if IsBattleOver():
		_owner.stateMachine.ChangeState(endBattleState)
	else:
		_owner.stateMachine.ChangeState(selectUnitState)

