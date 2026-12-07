class_name pile_manager
extends Node

signal draw_pile_updated(count: int)
signal discard_pile_updated(count: int)

var draw_pile: Array[CardData] = []
var discard_pile: Array[CardData] = []

func setup_deck(deck: Array[CardData]) -> void:
	if (draw_pile == []):
		print("Empty Draw Pile")
	draw_pile = deck.duplicate()
	discard_pile.clear()
	shuffle_draw_pile()

func shuffle_draw_pile() -> void:
	draw_pile.shuffle()
	draw_pile_updated.emit(draw_pile.size())

func draw_card() -> CardData:
	if draw_pile.is_empty():
		recycle_discard_pile()
	if draw_pile.is_empty():
		return null
	var card = draw_pile.pop_back()
	draw_pile_updated.emit(draw_pile.size())
	return card

func draw_cards(amount: int) -> Array[CardData]:
	var drawn: Array[CardData] = []
	for i in amount:
		var card = draw_card()
		if card:
			drawn.append(card)
	return drawn

func add_to_discard(card: CardData) -> void:
	discard_pile.append(card)
	discard_pile_updated.emit(discard_pile.size())

func discard_hand(cards: Array[CardData]) -> void:
	for card in cards:
		add_to_discard(card)

func recycle_discard_pile() -> void:
	draw_pile = discard_pile.duplicate()
	discard_pile.clear()
	shuffle_draw_pile()
	discard_pile_updated.emit(discard_pile.size())
	
