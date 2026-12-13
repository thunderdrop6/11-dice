extends Control


func _on_re_start_pressed() -> void:
	get_tree().reload_current_scene()
