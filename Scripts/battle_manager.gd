class_name battle_manager
extends Node

signal battle_won
signal battle_lost

@onready var hand: Hand = $Hand

func start_battle(deck: Array[CardData]) -> void:
	print ("Go")

#Signal "Cooldown up" 

func resolve_effects(card_data: CardData) -> void:
	for effect in card_data.effects:
		effect.apply()
