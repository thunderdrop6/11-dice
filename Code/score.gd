extends Label3D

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
	if DiceActive.size() > 2 and Input.is_action_just_pressed("Score"):
		for I in DiceActive.size():
			Score += DiceActive[I]
		print(Score)
