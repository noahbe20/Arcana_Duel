# draw_effect.gd
class_name DrawEffect
extends CardEffect

func apply(source, target) -> void:
	var battle = source.get_node("/root/Battle")
	var drawn = battle.pile_manager.draw_cards(value)
	for card in drawn:
		battle.hand.add_card(card)
