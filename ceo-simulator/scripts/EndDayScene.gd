extends Node

@onready var header = $CanvasLayer/EndOfDayCard/VBoxContainer/Header
@onready var deltaFirmValue = $CanvasLayer/EndOfDayCard/VBoxContainer/DeltaFirmValue
@onready var deltaEmployeeCount = $CanvasLayer/EndOfDayCard/VBoxContainer/DeltaEmployeeCount
@onready var deltaReputation = $CanvasLayer/EndOfDayCard/VBoxContainer/DeltaReputation
@onready var deltaCustomerCount = $CanvasLayer/EndOfDayCard/VBoxContainer/DeltaCustomerCount
 
var events = preload("res://scripts/Events.gd").new()

func _ready():
	header.text = "Bericht Tag: "+str(GlobalGameState.day)
	deltaFirmValue.text = "Firmenwert: "+str(GlobalGameState.firm_value)+" $"
	deltaEmployeeCount.text = "Mitarbeiteränderung: "+str(GlobalGameState.delta_employee_count)
	deltaReputation.text = "Firmenansehen: "+str(GlobalGameState.delta_reputation)
	deltaCustomerCount.text = "Kundenanzahl: "+str(GlobalGameState.delta_customer_count)
	_resize_background()
	get_viewport().size_changed.connect(_resize_background)
	
func _start_next_day():
	GlobalGameState.firm_value += GlobalGameState.calculate_profit_gain_from_customer()
	GlobalGameState.firm_value += GlobalGameState.profit_gain
	GlobalGameState.firm_value -= GlobalGameState.calculate_static_loss()
	
	if GlobalGameState.firm_value <= 0:
		GlobalGameState.game_state ="over"
		GlobalGameState.game_over_reason = "Du bist pleite"
		get_tree().change_scene_to_file("res://scenes/GameOver.tscn")
	else:
		GlobalGameState.day += 1
		GlobalGameState.anz_event_today = GlobalGameState.get_daily_event_count()
		
		GlobalGameState.delta_firm_value = 0
		GlobalGameState.delta_customer_count = 0
		GlobalGameState.delta_employee_count = 0
		GlobalGameState.delta_reputation = 0
		
		get_tree().change_scene_to_file("res://scenes/StartDayScene.tscn")

func _resize_background():
	var screen_size = get_viewport().get_visible_rect().size

	if $Background:
		$Background.size = screen_size
		$Background.position = Vector2.ZERO

	if $Foreground:
		$Foreground.size = screen_size
		$Foreground.position = Vector2.ZERO
