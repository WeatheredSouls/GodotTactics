extends Node
class_name Equippable

var defaultSlots:EquipSlots.Slot
var secondarySlots:EquipSlots.Slot
var slots:EquipSlots.Slot

var _isEquipped:bool
func OnEquip():
	if _isEquipped:
		return
	
	_isEquipped = true
	
	var features:Array[Feature] = Global.GetChildrenOfType(self.get_parent(), Feature)
	for node in features:
		node.Activate(Global.GetParentUnit(self))


func OnUnEquip():
	if not _isEquipped:
		return
	
	_isEquipped = false
	
	var features:Array[Feature] = Global.GetChildrenOfType(self.get_parent(), Feature)
	for node in features:
		node.Deactivate()
