extends Label3D

@onready var board: StaticBody3D = %Board
@onready var value: Label3D = %Value
@onready var cash: Label = %Cash
@onready var shop: Control = %Shop
@onready var score_2: Label3D = %Score2
@onready var dice_spots: Sprite3D = %DiceSpots

@onready var end_score: AudioStreamPlayer = %EndScore
@onready var select_dice: AudioStreamPlayer = %SelectDice
@onready var scored: AudioStreamPlayer = %Scored

@onready var spot_1: Node3D = %Spot1
@onready var spot_2: Node3D = %Spot2
@onready var spot_3: Node3D = %Spot3
@onready var spot_4: Node3D = %Spot4
@onready var spot_5: Node3D = %Spot5

@export var DiceActive = []
@export var BDiceActive = []
@export var DiceSpots = []
@export var Score = 0
@export var Money = 0
@export var Delay = 0.5
var total = 0
var scoring = false
func AddDice(roll : int, Adding : bool, Dice : Object):
	if not BDiceActive.size() == 5 and not scoring:
		if Adding:
			select_dice.pitch_scale = randf_range(1.2,1.6)
			select_dice.play()
			BDiceActive.append(Dice)
			DiceActive.append(roll)
			DiceSpots.append(Dice.global_position)
			if BDiceActive.find(Dice) == 0:
				Dice.global_position = spot_1.global_position
			if BDiceActive.find(Dice) == 1:
				Dice.global_position = spot_2.global_position
			if BDiceActive.find(Dice) == 2:
				Dice.global_position = spot_3.global_position
			if BDiceActive.find(Dice) == 3:
				Dice.global_position = spot_4.global_position
			if BDiceActive.find(Dice) == 4:
				Dice.global_position = spot_5.global_position
			
			text = "".join(DiceActive)
			Dice.add_to_group("Using")
	if not Adding and (not scoring) and null != DiceSpots.get(BDiceActive.find(Dice)):
		Dice.global_position = DiceSpots.get(BDiceActive.find(Dice))
		DiceSpots.erase(DiceSpots.get(BDiceActive.find(Dice)))
		DiceActive.remove_at(BDiceActive.find(Dice))
		BDiceActive.erase(Dice)
		
		Dice.remove_from_group("Using")
		
		for I in BDiceActive.size():
			var Die = BDiceActive.get(I)
			if BDiceActive.find(Die) == 0:
				Die.global_position = spot_1.global_position
			if BDiceActive.find(Die) == 1:
				Die.global_position = spot_2.global_position
			if BDiceActive.find(Die) == 2:
				Die.global_position = spot_3.global_position
			if BDiceActive.find(Die) == 3:
				Die.global_position = spot_4.global_position
			if BDiceActive.find(Die) == 4:
				Die.global_position = spot_5.global_position
		
		text = "".join(DiceActive)
		select_dice.pitch_scale = randf_range(0.6,0.8)
		select_dice.play()

func _process(_delta: float) -> void:
	if DiceActive.size() > 0 and Input.is_action_just_pressed("Score") and not scoring:
		total = Score
		scoring = true
		for A in DiceActive.size():
			if BDiceActive.get(A).is_in_group("D4"):
				board.D4S -= 1
			if BDiceActive.get(A).is_in_group("D6"):
				board.D6S -= 1
			if BDiceActive.get(A).is_in_group("D8"):
				board.D8S -= 1
			if BDiceActive.get(A).is_in_group("D12"):
				board.D12S -= 1
			var DA = DiceActive[A]
			Score += DA
			dice_spots.Change(0,[A])
			score_2.text = str(Score - total)
			await get_tree().create_timer(Delay).timeout
			dice_spots.Reset()
			Delay = lerp(Delay, 0.3, 0.2)
			if DiceActive.has(DA + 1) and DiceActive.has(DA + 2):
				#In Order
				Score += ((DA * (DA + 1) * (DA + 2)) * 2) * 10
				score_2.text = str(Score - total)
				dice_spots.Change(2,[A, A+1, A+2])
				await get_tree().create_timer(Delay).timeout
				dice_spots.Reset()
			for B in range(A + 1, DiceActive.size()):
				if DA == DiceActive[B]:
					#Pair
					dice_spots.Change(1,[A,B])
					Score += (DA * DiceActive[B]) * 15
					score_2.text = str(Score - total)
					await get_tree().create_timer(Delay).timeout
					dice_spots.Reset()
				if (DA + DiceActive[B]) % 11 == 0:
					#Multiple Of 11
					Score += ((DA + DiceActive[B]) * (DA + DiceActive[B])) * 5
					dice_spots.Change(3,[A,B])
					score_2.text = str(Score - total)
					await get_tree().create_timer(Delay).timeout
					dice_spots.Reset()
		value.text = str(Score)
		
		Delay = 0.5
		scored.pitch_scale = 1
		end_score.play()
		DiceActive = []
		BDiceActive = []
		text = ""
		scoring = false
		if not board.D4S + board.D6S + board.D8S == 0:
			board.NewRound()
	
	if board.D4S + board.D6S + board.D8S == 0 and Input.is_action_just_pressed("Score") and not shop.visible:
		Money += round(Score / 100)
		score_2.text = ""
		value.text = str(Score)
		cash.text = "$" + str(Money)
		shop.visible = true
