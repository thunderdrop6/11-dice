extends Control
var money = 0

@onready var candy: TextureButton = %Candy

@onready var Money: Label = %money
@onready var board: StaticBody3D = %Board

func _on_texture_button_pressed() -> void:
	if money > 0: 
		money -= 1  
		Money.text = str(money)

func _on_texture_button_2_pressed() -> void: 
	money += 1  
	Money.text = str(money)


func _on_texture_button_3_pressed() -> void:
	if money > 10: 
		candy.visible = false
		money -= 10 
		Money.text = str(money)


func _on_exit_pressed() -> void:
	visible = false
	board.NewGame()
	board.NewRound()
