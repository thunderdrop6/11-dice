extends StaticBody3D

const D6 = preload("res://Scenes/Dice/D6.tscn")

@onready var hand: Sprite3D = %Hand


@export var CanRoll = true


func _input(event: InputEvent) -> void:
	var Direction = Vector2(0,0)
	
	if event.is_action_pressed("RollDice"):
		hand.visible = true
		Direction = get_viewport().get_mouse_position()
	if event.is_action_released("RollDice"):
		hand.visible = false
		Direction = Direction.direction_to(get_viewport().get_mouse_position())
		print(Direction)
		Roll(Direction, 1)


func Roll(Direction: Vector2, D6Amount: int):
	if CanRoll:
		for i in D6Amount:
			var Dice6 = D6.instantiate()
			add_child(Dice6)
			Dice6.global_position = Vector3(0,2,0)
			Dice6.linear_velocity = Vector3(Direction.y,0,Direction.x) * 5
