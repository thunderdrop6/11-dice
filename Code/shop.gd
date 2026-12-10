extends Control
var money = 0

func _on_texture_button_pressed() -> void:
	update_money()
func update_money():
	money += 1  
	print(money)
