extends Label3D

@onready var board: StaticBody3D = %Board
@onready var value: Label3D = %Value
@onready var cash: Label3D = %Cash
@onready var shop: Control = %Shop

@export var DiceActive = []
@export var BDiceActive = []
@export var Score = 0
@export var Money = 0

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
	if DiceActive.size() > 0 and Input.is_action_just_pressed("Score"):
		for A in DiceActive.size():
			if BDiceActive.get(A).is_in_group("D6"):
				board.D4S -= 1
			if BDiceActive.get(A).is_in_group("D4"):
				board.D6S -= 1
			if BDiceActive.get(A).is_in_group("D8"):
				board.D8S -= 1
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
		value.text = str(Score)
		
		DiceActive = []
		BDiceActive = []
		text = ""
		if not board.D4S + board.D6S + board.D8S == 0:
			board.NewRound()
	
	if board.D4S + board.D6S + board.D8S == 0 and Input.is_action_just_pressed("Score"):
		Money += round(Score / 100)
		Score = 0
		value.text = ""
		cash.text = "$" + str(Money)
		shop.visible = true
