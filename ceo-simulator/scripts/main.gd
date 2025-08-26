extends Control

@onready var firm_label = $GameCurrenciesContainer/GameCurrencies/FirmValueLabel
@onready var day_label = $GameCurrenciesContainer/GameCurrencies/DayLabel
@onready var customer_label = $GameCurrenciesContainer/GameCurrencies/CustomerLabel
@onready var employee_label = $GameCurrenciesContainer/GameCurrencies/EmployeeLabel
@onready var startday_rect = $Background

@onready var end_day_button = $EndDay
@onready var next_event_button = $NextTask

@onready var remaining_tasks = $RemainingTasks

@onready var foreground = $Foreground

var game_state = preload("res://scripts/GameState.gd").new()
var events = preload("res://scripts/Events.gd").new()
var popup_scene = preload("res://scenes/EventPopup.tscn")

func _ready() -> void:
	if GlobalGameState.game_state == "over":
		GlobalGameState.rest_game()
		
	update_ui()

	events.loadEvents()
	
	update_coffee_cup()
	update_paper()
	GlobalGameState.events_today = events.generateRandomList(GlobalGameState.anz_event_today)
func update_ui():
	
	toggle_door(false)
	toggle_cat(false)
	
	firm_label.text = "Firmenwert: $"+str(GlobalGameState.firm_value)
	day_label.text = "Tag: " + str(GlobalGameState.day)
	customer_label.text = "Kunden: " + str(GlobalGameState.customer_count)
	employee_label.text = "Angestellte: " + str(GlobalGameState.employee_count)
	remaining_tasks.text = str(GlobalGameState.anz_event_today)+" Aufgaben verbleiben"

	if GlobalGameState.anz_event_today > 0:
		next_event_button.show()
		end_day_button.hide()
	else:
		next_event_button.hide()
		end_day_button.show()
	
	_on_resize()

func _on_StartDayButton_pressed():
	startday_rect.hide()
	next_event_button.show()

func show_next_event():
	if GlobalGameState.events_today.size() == 0:
		return
		
	GlobalGameState.current_event  = GlobalGameState.events_today.pop_front()
	next_event_button.hide()
	end_day_button.hide()
	toggle_door(true)
	
	# Katze bestimmen
	var cat_name = GlobalGameState.current_event.get("cat_name", GlobalGameState.current_event["avatar"]["name"].split(" ")[0])

	# Prüfen, ob die Katze existiert
	if not $Cats.has_node(cat_name):
		cat_name = "Kevin"  # temporärer Fallback

	toggle_cat(true, cat_name)

	var popup = popup_scene.instantiate()
	popup.set_event()
	add_child(popup)
	popup.popup_closed.connect(_on_popup_closed)


func _on_EventButton_pressed():
	events.loadEvents()
	var _event_list = events.generateRandomList(1)

	if _event_list.size() > 0:
		var event_data = _event_list[0]
		GlobalGameState.current_event = event_data
		
	# Katze bestimmen
	var cat_name = GlobalGameState.current_event.get("cat_name", GlobalGameState.current_event["avatar"]["name"].split(" ")[0])

	# Prüfen, ob die Katze existiert
	if not $Cats.has_node(cat_name):
		cat_name = "Kevin"  # temporärer Fallback

	toggle_cat(true, cat_name)


func _on_popup_closed():
	if GlobalGameState.game_state == "over":
		get_tree().change_scene_to_file("res://scenes/GameOver.tscn")
	GlobalGameState.anz_event_today -= 1
	update_ui()

func _on_EndDayButton_pressed():
	get_tree().change_scene_to_file("res://scenes/EndDayScene.tscn")

func _notification(what):
	if what == NOTIFICATION_RESIZED:
		update_coffee_cup()
		update_paper()
		# Nur die aktuell sichtbare Katze aktualisieren
		for c in $Cats.get_children():
			if c.visible:
				update_cat(c.name)
		_on_resize()


func toggle_cat(present: bool, cat_name: String = "Kevin") -> void:
	if not present:
		# Alle Katzen ausblenden
		for c in $Cats.get_children():
			c.visible = false
		return
	
	# Gewünschte Katze anzeigen
	update_cat(cat_name)

func toggle_door(open: bool) -> void:
	$Background.visible = not open
	$BackgroundOpenDoor.visible = open

func update_coffee_cup():
	var background = $Foreground
	var cup = $Foreground/Cup

	var bg_size = background.size
	var tex_size = cup.texture.get_size()
	
	if not cup:
		return
		
	# Skalierung: proportional zur Höhe
	var desired_height_ratio = 0.17
	var scale_factor = (bg_size.y * desired_height_ratio) / tex_size.y
	cup.scale = Vector2.ONE * scale_factor
	var scaled_size = tex_size * scale_factor

	# Manuell einstellbares Padding
	var padding_left = 0.195 * bg_size.x   # Abstand vom linken Rand
	var padding_bottom = 0.11 * bg_size.y # Abstand vom unteren Rand

	# Position: unten links mit Padding
	var position_x = padding_left + scaled_size.x / 2
	var position_y = bg_size.y - padding_bottom - scaled_size.y / 2
	cup.position = Vector2(position_x, position_y)

func update_paper():
	var background = $Foreground
	var paper = $Foreground/Paper

	if not paper:
		return

	var bg_size = background.size
	var tex_size = paper.texture.get_size()
	
	# Skalierung: proportional zur Höhe
	var desired_height_ratio = 0.12  # Höhe
	var scale_factor = (bg_size.y * desired_height_ratio) / tex_size.y
	paper.scale = Vector2.ONE * scale_factor
	var scaled_size = tex_size * scale_factor

	# Manuell einstellbares Padding
	var padding_left = 0.05 * bg_size.x   # Padding left
	var padding_bottom = 0.03 * bg_size.y # Padding bottom

	# Position: unten links mit Padding
	var position_x = padding_left + scaled_size.x / 2
	var position_y = bg_size.y - padding_bottom - scaled_size.y / 2
	paper.position = Vector2(position_x, position_y)


func update_cat(cat_name: String):
	var container = $Cats
	
	# Alle Katzen ausblenden
	for c in container.get_children():
		c.visible = false
	
	# Die gewünschte Katze holen
	var cat = container.get_node_or_null(cat_name)
	if not cat:
		print("Katze nicht gefunden: ", cat_name)
		return
	
	cat.visible = true
	
	var container_size = container.size
	var tex_size = cat.texture.get_size()
	
	# Skalierung proportional zur Höhe
	var desired_height_ratio = 0.6
	var scale_factor = (container_size.y * desired_height_ratio) / tex_size.y
	cat.scale = Vector2.ONE * scale_factor
	var scaled_size = tex_size * scale_factor

	# Manuell einstellbares Padding
	var padding_left = 0.65 * container_size.x
	var padding_bottom = 0.1 * container_size.y

	# Position setzen
	var position_x = padding_left + scaled_size.x / 2
	var position_y = container_size.y - padding_bottom - scaled_size.y / 2
	cat.position = Vector2(position_x, position_y)


func _on_resize():
	var screen_size = get_viewport_rect().size
	var screen_width = screen_size[0]
	var scrren_hight = screen_size[1]
	var scale_width = screen_width / 1152
	var scale_hight = scrren_hight / 648
	
	if next_event_button:
		var button_position_x = 416 * scale_width
		var button_position_y = 311 * scale_hight
		
		var button_size_x = 300 * scale_width
		var button_size_y = 141 * scale_hight
		
		var position_vector = Vector2(button_position_x, button_position_y)
		var size_vector = Vector2(button_size_x, button_size_y)
		
		next_event_button.set_position(position_vector)
		end_day_button.set_position(position_vector)
		
		next_event_button.set_size(size_vector)
		end_day_button.set_size(size_vector)
