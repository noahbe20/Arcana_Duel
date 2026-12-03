class_name CardData
extends Resource

@export var card_name: String = ""
@export var mana_cost: int = 1
@export var description: String = ""
@export var card_art: Texture2D
@export var card_type: CardType = CardType.ATTACK
@export var effects: Array[CardEffect] = []

enum CardType { ATTACK, SKILL, POWER }
