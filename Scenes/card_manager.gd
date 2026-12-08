extends Node

func _ready():
	print_stack()
	for i in range (1,9):
		var timer = get_node("Timers/Card" + str(i))
		var callable = _on_timer_timeout.bind(i)
		
		if not timer.timeout.is_connected(callable):
			timer.timeout.connect(callable)
	print("Setup Done")

## KI aktivieren, cooldowns auslösen
## Soll von Signal ausgelöst werden
func battle_start(deck: Array[CardData]):
	print("start")
	set_cooldowns(deck)

## timer für cooldowns starten
func set_cooldowns(deck: Array[CardData])->void:
	var timers = get_node("Timers").get_children()
	for i in len(deck):
		timers[i].wait_time = deck[i].cooldown
		timers[i].start()

## Wenn Timer fertig, Karte spielen
func _on_timer_timeout(cardnr:int):
	print("Card "+ str(cardnr) +" used")

#func play_cards(deck: Array[CardData]) -> void:
	#for card in deck:
		#await_cooldown(card.cooldown)
#
#func await_cooldown(duration: float) -> bool:
	#await get_tree().create_timer(duration).timeout
	#return true
