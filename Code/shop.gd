extends Control
var money = 0
@onready var texture_button_3: TextureButton = %TextureButton3

@onready var Money: Label = %money

func _on_texture_button_pressed() -> void:
	if money > 0: 
		money -= 1  
		Money.text = str(money)

func _on_texture_button_2_pressed() -> void: 
	money += 1  
	Money.text = str(money)


func _on_texture_button_3_pressed() -> void:
	if money > 10: 
		texture_button_3.visible = false
		money -= 10 
		Money.text = str(money)
