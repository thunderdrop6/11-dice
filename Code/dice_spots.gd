extends Sprite3D

@onready var dice_spot_1: Sprite3D = %DiceSpot1
@onready var dice_spot_2: Sprite3D = %DiceSpot2
@onready var dice_spot_3: Sprite3D = %DiceSpot3
@onready var dice_spot_4: Sprite3D = %DiceSpot4
@onready var dice_spot_5: Sprite3D = %DiceSpot5
@onready var scored: AudioStreamPlayer = %Scored

var Num = Color.YELLOW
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

func Change(Type : int, spots : Array):
	
	scored.pitch_scale = lerpf(scored.pitch_scale, 3, 0.1)
	scored.play()
	
	var colored = Color.DEEP_PINK
	if Type == 0:
		colored = Num
	if Type == 1:
		colored = Pair
	if Type == 2:
		colored = Straight
	if Type == 3:
		colored = Elevens
	
	for I in spots:
		
		if I == 0:
			dice_spot_1.modulate = colored
			dice_spot_1.modulate.a = MaxA
		elif I == 1:
			dice_spot_2.modulate = colored
			dice_spot_2.modulate.a = MaxA
		elif I == 2:
			dice_spot_3.modulate = colored
			dice_spot_3.modulate.a = MaxA
		elif I == 3:
			dice_spot_4.modulate = colored
			dice_spot_4.modulate.a = MaxA
		elif I == 4:
			dice_spot_5.modulate = colored
			dice_spot_5.modulate.a = MaxA

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass
