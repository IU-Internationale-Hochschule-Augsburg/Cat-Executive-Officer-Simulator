extends Node

@onready var news_container_1 = $CanvasLayer/MarginContainer/VBoxContainer/News1
@onready var news_container_2 = $CanvasLayer/MarginContainer/VBoxContainer/News2
@onready var news_container_3 = $CanvasLayer/MarginContainer/VBoxContainer/News3

 
func _ready():
	var all_news = GlobalGameState.news_tomorrow.duplicate()
	
	var news_displayed = []
	for i in range(3):
		all_news.shuffle()
		news_displayed.push_back(all_news.pop_back())
	var display_text = ""

	news_container_1.text = news_displayed[0]
	news_container_2.text = news_displayed[1]
	news_container_3.text = news_displayed[2]
	
	_resize_background()
	get_viewport().size_changed.connect(_resize_background)

func _resize_background():
	var screen_size = get_viewport().get_visible_rect().size

	if $Background:
		$Background.size = screen_size
		$Background.position = Vector2.ZERO

	if $Foreground:
		$Foreground.size = screen_size
		$Foreground.position = Vector2.ZERO

func _on_to_task_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/Main.tscn")
