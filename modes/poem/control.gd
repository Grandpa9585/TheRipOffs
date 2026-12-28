extends Control

@onready var v_box_container: GridContainer = $Panel/MarginContainer/VBoxContainer
var button_list: Array[Button]
@export var poem: PoemWords
@export var character: PoemWords.CHARACTER


func _ready() -> void:
	for button in v_box_container.get_children():
		if button is Button:
			button_list.append(button)
	changeTextOnButtons()

func changeTextOnButtons():
	var new_texts: Array[String] = poem.get_poem_random_words(poem.get_character_words(character)).duplicate()
	new_texts.shuffle()
	for button in button_list:
		button.text = new_texts.pop_back()
