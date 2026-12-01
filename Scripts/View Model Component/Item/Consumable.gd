extends Node
class_name Consumable

func Consume(targetObj:Node):
	var features:Array[Feature] = Global.GetChildrenOfType(self.get_parent(), Feature)

	for node in features:
		node.Apply(targetObj)
