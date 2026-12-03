class_name battle_manager
extends Node

enum BattleState { PLAYER_TURN, ENEMY_TURN, ANIMATING, BATTLE_OVER }

signal turn_started(mana: int)
signal mana_changed(current: int, max: int)
signal battle_won
signal battle_lost

@export var max_mana: int = 3
@export var cards_per_draw: int = 5

var current_mana: int = 0
var state: BattleState = BattleState.PLAYER_TURN

@onready var hand: Hand = $Hand
@onready var pile_manager: pile_manager = $PileManager

func start_battle(deck: Array[CardData]) -> void:
	pile_manager.setup_deck(deck)
	start_player_turn()

func start_player_turn() -> void:
	state = BattleState.PLAYER_TURN
	current_mana = max_mana
	mana_changed.emit(current_mana, max_mana)

	var drawn = pile_manager.draw_cards(cards_per_draw)
	for card_data in drawn:
		hand.add_card(card_data)

	turn_started.emit(current_mana)

func try_play_card(card_data: CardData) -> bool:
	if state != BattleState.PLAYER_TURN:
		return false
	if card_data.mana_cost > current_mana:
		return false

	current_mana -= card_data.mana_cost
	mana_changed.emit(current_mana, max_mana)
	resolve_effects(card_data)
	pile_manager.add_to_discard(card_data)
	return true

func resolve_effects(card_data: CardData) -> void:
	for effect in card_data.effects:
		effect.apply()

func end_player_turn() -> void:
	var remaining = hand.clear_hand()
	pile_manager.discard_hand(remaining)
	state = BattleState.ENEMY_TURN
	# Enemy AI goes here
	# After enemy finishes:
	start_player_turn()
