extends Sprite3D

@onready var dice_spot_1: Sprite3D = %DiceSpot1
@onready var dice_spot_2: Sprite3D = %DiceSpot2
@onready var dice_spot_3: Sprite3D = %DiceSpot3
@onready var dice_spot_4: Sprite3D = %DiceSpot4
@onready var dice_spot_5: Sprite3D = %DiceSpot5

var Pair = Color.DEEP_SKY_BLUE
var Straight = Color.GREEN
var Elevens = Color.RED

var MaxA = 0.6

func _ready() -> void:
	pass

func Reset():
	dice_spot_1.modulate.a = 0
	dice_spot_2.modulate.a = 0
	dice_spot_3.modulate.a = 0
	dice_spot_4.modulate.a = 0
	dice_spot_5.modulate.a = 0

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass
