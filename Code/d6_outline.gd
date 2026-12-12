extends MeshInstance3D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass

func ChangeOutline(Size :int, Colors : Color):
	material_override.set_shader_parameter("size", Size)
	material_override.set_shader_parameter("color", Colors)

func _process(_delta: float) -> void:
	pass
