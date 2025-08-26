extends Node

class_name Events

var file := "res://data/Events.json"
var all_events: Array = []

func loadEvents():
	
	var file_obj = FileAccess.open(file, FileAccess.READ)
	if file_obj:
		var content := file_obj.get_as_text()
		var result = JSON.parse_string(content)
		if result is Array:
			all_events = result
		else:
			push_error("Fehler beim Parsen der JSON-Datei.")
	else:
		push_error("Datei konnte nicht geöffnet werden: " + file)

func generateRandomList(anz):
	var selected_events = []
	
	if all_events.size()==0:
		push_error("Keine Events geladen. Bitte zuerst 'loadEvents()' ausführen.")
		return selected_events  # Leeres Array zurückgeben
	
	if anz > all_events.size():
		push_error("Anzahl der gewünschten Events (" + str(anz) + ") ist größer als die vorhandenen Events (" + str(all_events.size()) + ")!")
		return all_events.duplicate()  # Oder einfach alle zurückgeben
	
	var indices = []
	for i in range(all_events.size()):
		indices.append(i)
	indices.shuffle()
	
	for i in range(anz):
		selected_events.append(all_events[indices[i]])

	return selected_events
