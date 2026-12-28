class_name UIDialogue
extends Control

@onready var content: RichTextLabel = %Content
@onready var type_timer: Timer = %TypeTimer
@onready var pause_timer: Timer = %PauseTimer

var dialogue: ParserOk
var instruction_index: int = 0

func _ready() -> void:
	get_tree().create_timer(5.0)
	var parsed = TextParser.parse_text("Hello world this is a moderatel long text just passing through{p=5.0} {s=2.0}Hello world this is a text being typed slower")
	type_message(parsed)

func type_message(input: ParserOk) -> void:
	dialogue = input
	content.bbcode_text = dialogue.bbcode_text
	content.visible_characters = 0
	type_timer.start()

func _on_type_timer_timeout() -> void:
	var curr = content.visible_characters
	var isInstructionEmpty = instruction_index >= dialogue.instructions.size()
	var instruction = dialogue.instructions[instruction_index] if !isInstructionEmpty else null
	if !isInstructionEmpty && curr == instruction.position:
		if instruction.type == "speed":
			content.visible_characters += 1
			type_timer.wait_time = instruction.value
			type_timer.start()
		elif instruction.type == "pause":
			type_timer.stop()
			content.visible_characters += 1
			pause_timer.wait_time = instruction.value
			pause_timer.start()
		instruction_index += 1
	elif curr < dialogue.bbcode_text.length():
		content.visible_characters += 1
	else:
		type_timer.stop()

func _on_pause_timer_timeout() -> void:
	type_timer.start()
