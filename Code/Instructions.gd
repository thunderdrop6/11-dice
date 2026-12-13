extends Sprite3D

@onready var board: StaticBody3D = %Board
@onready var add: Sprite3D = %Add
@onready var right: Sprite3D = %Right

func _process(_delta: float) -> void:
	if board.CanRoll:
		add.visible = false
		right.visible = false
		visible = true
	else:
		visible = false
		add.visible = true
		right.visible = true
	
