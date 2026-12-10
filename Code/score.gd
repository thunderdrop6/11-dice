extends Label3D

@onready var board: StaticBody3D = %Board
@onready var value: Label3D = %Value

@export var DiceActive = []
@export var BDiceActive = []
@export var Score = 0

func AddDice(roll : int, Adding : bool, Dice : Object):
	if Adding:
		BDiceActive.append(Dice)
		DiceActive.append(roll)
		text = "".join(DiceActive)
	else:
		DiceActive.remove_at(BDiceActive.find(Dice))
		BDiceActive.erase(Dice)
		text = "".join(DiceActive)

func _process(_delta: float) -> void:
	if DiceActive.size() > 1 and Input.is_action_just_pressed("Score"):
		for A in DiceActive.size():
			var DA = DiceActive[A]
			Score += DA
			if DiceActive.has(DA + 1) and DiceActive.has(DA + 2):
				#In Order
				Score += ((DA * (DA + 1) * (DA + 2)) * 2) * 10
			for B in range(A + 1, DiceActive.size()):
				if DA == DiceActive[B]:
					#Pair
					Score += (DA * DiceActive[B]) * 15
				if (DA + DiceActive[B]) % 11 == 0:
					Score += ((DA + DiceActive[B]) * (DA + DiceActive[B])) * 5
					#Multiple Of 11
					print("11's")
		value.text = str(Score)
		
		DiceActive = []
		BDiceActive = []
		text = ""
		board.NewRound()
