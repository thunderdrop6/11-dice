extends Control

@onready var board: StaticBody3D = %Board


func _on_start_pressed() -> void:
	visible = false
	board.CanRoll = true
