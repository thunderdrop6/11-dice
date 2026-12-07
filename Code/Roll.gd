extends StaticBody3D

const D6 = preload("res://Scenes/Dice/D6.tscn")

@onready var hand: Sprite3D = %Hand

@export var Strength = 3
@export var CanRoll = true

var Direction: Vector2 = Vector2.ZERO

func _input(event: InputEvent) -> void:
	
	if event.is_action_pressed("RollDice"):
		hand.visible = true
		Direction = get_viewport().get_mouse_position()
	if event.is_action_released("RollDice"):
		hand.visible = false
		Direction = (get_viewport().get_mouse_position() - Direction).normalized()
		Roll(Direction, 1)


func Roll(ThrowDirection: Vector2, D6Amount: int):
	if CanRoll:
		for i in D6Amount:
			var Dice6 = D6.instantiate()
			add_child(Dice6)
			Dice6.global_position = Vector3(0,2,0)
			Dice6.linear_velocity = Vector3(ThrowDirection.x, 0, ThrowDirection.y) * Strength
			Dice6.rotation = Vector3(randf_range(-360, 360), randf_range(-360, 360), randf_range(-360, 360))
