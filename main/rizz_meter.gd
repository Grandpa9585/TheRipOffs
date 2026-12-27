extends Control
class_name RizzMeter

@onready var progress_bar: ProgressBar = $ProgressBar

func _ready() -> void:
	pass

func showRizzMeterValue():
	return progress_bar.value

func increaseRizzMeter(value):
	progress_bar.value += value
	return progress_bar.value
	
func decreaseRizzMeter(value):
	progress_bar.value -= value
	return progress_bar.value
