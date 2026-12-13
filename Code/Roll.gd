extends StaticBody3D

const D6 = preload("res://Scenes/Dice/D6.tscn")
const D4 = preload("res://Scenes/Dice/D4.tscn")
const D8 = preload("res://Scenes/Dice/D8.tscn")
const D12 = preload("res://Scenes/Dice/D12.tscn")



@onready var shake_dice: AudioStreamPlayer = %ShakeDice
@onready var rolled: AudioStreamPlayer = %Rolled
@onready var dice_end: Timer = $"../SFX/ShakeDice/DiceEnd"


@onready var hand: Sprite3D = %Hand
@onready var score: Label3D = %Score

@export var Strength = 4
@export var CanRoll = true

@export var MaxD12 = 2
@export var MaxD8 = 2
@export var MaxD6 = 2
@export var MaxD4 = 2

@export var D12S = 0
@export var D8S = 0
@export var D6S = 0
@export var D4S = 0

var RoundNum = 0

var Direction: Vector2 = Vector2.ZERO

func _ready() -> void:
	D6S = MaxD6
	D4S = MaxD4
	D8S = MaxD8
	D12S = MaxD12

func _input(event: InputEvent) -> void:
	if CanRoll:
		if event.is_action_pressed("RollDice"):
			hand.visible = true
			Direction = get_viewport().get_mouse_position()
			shake_dice.play()
		if event.is_action_released("RollDice"):
			hand.visible = false
			Direction = (get_viewport().get_mouse_position() - Direction).normalized()
			Roll(Direction, D4S, D6S, D8S, D12S)
			CanRoll = false
			dice_end.start()
			rolled.play()


func Roll(ThrowDirection: Vector2, D4Amount: int, D6Amount: int, D8Amount : int, D12Amount : int):
	if CanRoll:
		for i in D4Amount:
			var Dice4 = D4.instantiate()
			RollDice(Dice4, ThrowDirection)
		for i in D6Amount:
			var Dice6 = D6.instantiate()
			RollDice(Dice6, ThrowDirection)
		for i in D8Amount:
			var Dice8 = D8.instantiate()
			RollDice(Dice8, ThrowDirection)
		for i in D12Amount:
			var Dice12 = D12.instantiate()
			RollDice(Dice12, ThrowDirection)
		

func RollDice(DiceRolled: Object, ThrowDirection: Vector2):
	add_child(DiceRolled)
	DiceRolled.global_position = Vector3(0,2,0)
	var ThrowX = (ThrowDirection.x * randf_range(0.5,2)) + randf_range(-1,1)
	var ThrowY = (ThrowDirection.y * randf_range(0.5,2)) + randf_range(-1,1)
	DiceRolled.linear_velocity = Vector3(ThrowX, 0, ThrowY) * Strength
	DiceRolled.rotation = Vector3(randf_range(-360, 360), randf_range(-360, 360), randf_range(-360, 360))
	DiceRolled.angular_velocity = Vector3(randf_range(-10, 10), randf_range(-10, 10), randf_range(-10, 10))

func Land(Rolled : int, Adding : bool, Dice : Object):
	score.AddDice(Rolled, Adding, Dice)

func Switch(Dice : Object):
	find_child(Dice.name).Swich()

func NewRound():
	RoundNum += 1
	for I in get_child_count():
		if get_child(I).is_in_group("Dice"):
			get_child(I).queue_free()
	
	CanRoll = true

func NewGame():
	D6S = MaxD6
	D4S = MaxD4
	D8S = MaxD8
	D12S = MaxD12


func _on_dice_end_timeout() -> void:
	shake_dice.stop()
