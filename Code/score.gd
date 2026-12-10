extends Label3D

@onready var board: StaticBody3D = %Board
@onready var value: Label3D = %Value

@export var DiceActive = []
@export var Score = 0

func AddDice(roll : int, Adding : bool):
	if Adding:
		DiceActive.append(roll)
		text = "".join(DiceActive)
	else:
		DiceActive.erase(roll)
		text = "".join(DiceActive)

func _process(_delta: float) -> void:
	if DiceActive.size() > 1 and Input.is_action_just_pressed("Score"):
		for A in DiceActive.size():
			Score += DiceActive[A]
			for B in range(A + 1, DiceActive.size()):
				if DiceActive[A] == DiceActive[B]:
					Score += DiceActive[A] * DiceActive[B]
		value.text = str(Score)
		
		DiceActive = []
		board.NewRound()
