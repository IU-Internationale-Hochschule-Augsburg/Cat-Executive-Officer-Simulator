extends Control

signal popup_closed
var event_data

func set_event():
	$CenterContainer/PanelContainer/PaddingContainer/VBoxContainer/TitleLabel.text = GlobalGameState.current_event.title
	$CenterContainer/PanelContainer/PaddingContainer/VBoxContainer/MarginContainer/VBoxContainer/DescriptionLabel.text = GlobalGameState.current_event.description

	var avatar = GlobalGameState.current_event.avatar
	$CenterContainer/PanelContainer/PaddingContainer/VBoxContainer/MarginContainer/VBoxContainer/AvatarName.text = avatar.name
	$CenterContainer/PanelContainer/PaddingContainer/VBoxContainer/MarginContainer/VBoxContainer/AvatarGreeting.text = avatar.greeting
	$CenterContainer/PanelContainer/PaddingContainer/VBoxContainer/MarginContainer/VBoxContainer/AvatarFarewell.text = avatar.farewell


func parse_consequence(change: Dictionary) -> String:
	var ident = change.get("ident", "???")
	var value = change.get("baseValue", 0)
	var text = change.get("consequenz", "")
	var aritma = "+" if value >= 0 else ""
	return text

func _on_accept_pressed():
	for change in GlobalGameState.current_event.effekt.accept:
			if GlobalGameState.update_currency(change.ident, change.baseValue):
				GlobalGameState.game_over_reason = change.consequenz
				GlobalGameState.game_state ="over"
	
	GlobalGameState.news_tomorrow.push_back(GlobalGameState.current_event.news)
	
	GlobalGameState.current_event = {}
	
	emit_signal("popup_closed")
	queue_free()

func _on_decline_pressed():
	for change in GlobalGameState.current_event.effekt.decline:
		if GlobalGameState.update_currency(change.ident, change.baseValue if change.has('baseValue') else 0):
			GlobalGameState.game_over_reason = change.consequenz
			GlobalGameState.game_state ="over"
		
	GlobalGameState.news_tomorrow.push_back(GlobalGameState.current_event.news)
	
	GlobalGameState.current_event = {}
	
	emit_signal("popup_closed")
	queue_free()
