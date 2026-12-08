class_name Hand
extends HBoxContainer

const CARD_SCENE = preload("res://scenes/card_ui.tscn")

signal card_played(card_data: CardData)

func add_card(card_data: CardData) -> void:
	var card_ui = CARD_SCENE.instantiate()
	add_child(card_ui)
	card_ui.card_data = card_data
	card_ui.card_played.connect(_on_card_played.bind(card_ui))

func remove_card(card_ui: CardUI) -> void:
	card_ui.queue_free()

func clear_hand() -> Array[CardData]:
	var remaining: Array[CardData] = []
	for child in get_children():
		if child is CardUI:
			remaining.append(child.card_data)
			child.queue_free()
	return remaining

func _on_card_played(card_data: CardData, card_ui: CardUI) -> void:
	card_played.emit(card_data)
	remove_card(card_ui)
