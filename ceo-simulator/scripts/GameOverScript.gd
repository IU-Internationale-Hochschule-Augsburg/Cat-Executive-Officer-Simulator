extends Node

@onready var reason = $CenterContainer/Row/Reason

func _ready():
	reason.text = GlobalGameState.game_over_reason


func handle_restart_button():
	get_tree().change_scene_to_file("res://scenes/Main.tscn")
	
