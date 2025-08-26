extends Node

class_name GameState

var day := 1

var game_state := "new_game"

var firm_value := 1000
var profit_gain := 0
var customer_count := 100
var employee_count := 1
var static_daily_loss := 200
var reputation := 3

var product_price := 50
var customer_buy_percent := 0.1

var delta_firm_value := 0
var delta_customer_count := 0
var delta_employee_count := 0
var delta_reputation := 0

var events_today =[]

var anz_event_today := 3

var news_tomorrow := []

var current_event = {}

var game_over_reason := ""

func calculate_static_loss()-> int:
	return (employee_count * 25) + static_daily_loss

func calculate_profit_gain_from_customer():
	return round((customer_buy_percent * customer_count + (reputation / 20)) * product_price )

func update_currency(indent, value):
	if indent == "firm_value":
		firm_value += value
		delta_firm_value += value
		
	elif indent == "profit_gain":
		profit_gain += value
	
	elif indent == "customer_count":
		customer_count += value
		delta_customer_count += value
		
		if customer_count < 0 :
			customer_count = 0
	elif indent == "employee_count":
		employee_count += value
		delta_employee_count += value
		
		if employee_count < 0 :
			employee_count = 0
			
	elif indent == "reputation":
		reputation += value
		delta_reputation += value
	elif indent == "special":
		return true
	
	return false
	
func get_daily_event_count():
	var min_start := 2
	var min_end := 10
	var max_start := 5
	var max_end := 15
	var max_day := 100

	# Absicherung gegen Tag < 1
	day = clamp(day, 1, max_day)

	# Logarithmisch interpolieren
	var log_scale := log(day) / log(max_day)

	var lower_bound = round(min_start + (min_end - min_start) * log_scale)
	var upper_bound = round(max_start + (max_end - max_start) * log_scale)

	# Zufällige Zahl zwischen beiden Werten zurückgeben
	return randi_range(lower_bound, upper_bound)
	
func rest_game():
	day = 1

	game_state = "new_game"

	firm_value = 1000
	profit_gain = 0
	customer_count = 100
	employee_count = 1
	static_daily_loss = 250
	reputation = 3

	product_price = 75
	customer_buy_percent = 0.05

	delta_firm_value = 0
	delta_customer_count = 0
	delta_employee_count = 0
	delta_reputation = 0

	events_today =[]

	anz_event_today = 3

	news_tomorrow = []

	current_event = {}
	game_over_reason = ""
