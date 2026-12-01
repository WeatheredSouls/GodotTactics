extends Node

var battleController:BattleController

static func GetParentUnit(node:Node):
	var parent = node.get_parent()
	if parent == null:
		return null
	if parent is Unit:
		return parent
	return GetParentUnit(parent)

static func GetChildrenOfType(obj:Node, type:GDScript):
	var children:Array[Node] = obj.get_children()
	var filtered:= Array([], TYPE_OBJECT, &"Node", type)
	filtered.assign(children.filter(func(node): return is_instance_of(node, type) && !node.is_queued_for_deletion()))
	return filtered

static func GetChildOfType(obj:Node, type:GDScript):
	var children = GetChildrenOfType(obj, type)
	return children[0] if children else null
