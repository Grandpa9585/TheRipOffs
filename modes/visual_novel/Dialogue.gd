class_name Dialogue
extends Control

@onready var content: RichTextLabel = %Content
@onready var type_timer: Timer = %TypeTimer
@onready var pause_timer: Timer = %PauseTimer

func _ready() -> void:
	get_tree().create_timer(1.0)
	update_message("Hello world")

func update_message(message: String) -> void:
	content.bbcode_text = message
	content.visible_characters = 0
	type_timer.start()

func _on_type_timer_timeout() -> void:
	if content.visible_characters < content.text.length():
		content.visible_characters += 1
	else:
		type_timer.stop()
