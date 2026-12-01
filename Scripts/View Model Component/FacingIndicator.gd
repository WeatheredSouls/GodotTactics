extends Node
class_name FacingIndicator

@export var directions:Array[MeshInstance3D]
@export var normal:StandardMaterial3D
@export var selected:StandardMaterial3D

func SetDirection(dir:Directions.Dirs):
	for i in 4:
		var directionMaterial:StandardMaterial3D = selected if i == dir else normal
		directions[i].set_surface_override_material(0, directionMaterial)
