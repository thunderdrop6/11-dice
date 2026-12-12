extends Control

@onready var candy: TextureButton = %Candy
@onready var Money: Label = %money
@onready var board: StaticBody3D = %Board
@onready var score: Label3D = %Score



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
