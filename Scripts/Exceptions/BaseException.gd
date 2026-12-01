extends Node
class_name BaseException

var toggle:bool
var defaultToggle:bool:
	get:
		return _defaultToggle
var _defaultToggle:bool

func _init(default:bool):
	_defaultToggle = default
	toggle = _defaultToggle

func FlipToggle():
	toggle = !_defaultToggle
