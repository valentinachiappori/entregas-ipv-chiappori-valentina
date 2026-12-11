extends Control


func _ready() -> void:
	hide()

func _unhandled_input(event: InputEvent) -> void:
	if visible && event.is_action_released(&"pause_menu"):
		get_viewport().set_input_as_handled()
		hide()


func _on_return_button_pressed() -> void:
	hide()
