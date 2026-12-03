# damage_effect.gd
class_name DamageEffect
extends CardEffect

func apply(source, target) -> void:
	if target.has_method("take_damage"):
		target.take_damage(value)
