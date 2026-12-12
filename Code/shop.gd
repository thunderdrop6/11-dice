extends Control

@onready var candy: TextureButton = %Candy
@onready var Money: Label = %money
@onready var board: StaticBody3D = %Board
@onready var score: Label3D = %Score
@onready var cash: Label3D = %Cash

var D6Price = 3

func _on_texture_button_pressed() -> void:
	if score.Money > 0: 
		score.Money -= 1  
		Money.text = str(score.Money)
func _on_texture_button_2_pressed() -> void: 
	score.Money += 1  
	Money.text = str(score.Money)
func _on_texture_button_3_pressed() -> void:
	if score.Money > 10: 
		candy.visible = false
		score.Money -= 10 
		Money.text = str(score.Money)


func _on_exit_pressed() -> void:
	visible = false
	board.NewGame()
	board.NewRound()


func _on_d_6_buy_pressed() -> void:
	if score.Money >= D6Price:
		score.Money -= D6Price
		board.MaxD6 += 1
		cash.text = str(score.Money)
