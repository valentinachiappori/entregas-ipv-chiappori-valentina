extends Control

signal return_selected()

@onready var options_menu: Control = $OptionsMenu


func _ready() -> void:
	hide_custom()


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_released(&"pause_menu"):
		if options_menu.visible:
			return
		if visible:
			hide_custom()
		else:
			show_custom()


func _on_resume_button_pressed() -> void:
	hide_custom()


func _on_return_button_pressed() -> void:
	hide_custom()
	return_selected.emit()


func show_custom() -> void:
	show()
	get_tree().paused = true


func hide_custom() -> void:
	hide()
	options_menu.hide()
	get_tree().paused = false
