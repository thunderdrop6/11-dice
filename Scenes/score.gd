extends Label3D

@export var DiceActive = []
@export var TotalDice = 3

func DiceSettle(Position : int, Roll : int, Sides : int):
	DiceActive.append(str(Position) + "," + str(Roll) + "," + str(Sides))
	print(DiceActive)
