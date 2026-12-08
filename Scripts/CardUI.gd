class_name CardUI
extends PanelContainer

signal card_played(card_data: CardData)

@export var card_data: CardData:
	set(value):
		card_data = value
		_update_display()

@onready var card_name_label = $MarginContainer/VBoxContainer/TopRow/CardName
@onready var mana_cost_label = $MarginContainer/VBoxContainer/TopRow/ManaCost
@onready var card_art_rect = $MarginContainer/VBoxContainer/CardArt
@onready var description_label = $MarginContainer/VBoxContainer/Description

func _update_display() -> void:
	if not is_inside_tree():
		await ready
	card_name_label.text = card_data.card_name
	mana_cost_label.text = str(card_data.mana_cost)
	description_label.text = card_data.description
	if card_data.card_art:
		card_art_rect.texture = card_data.card_art

func _gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			card_played.emit(card_data)
			
#For drag-and-drop targeting 
#(dragging cards onto enemies),
# extend this with Godot’s built-in 
#_get_drag_data() and _can_drop_data() 
#methods on the card and target nodes. 
#Start with click-to-play first, 
#then add drag support once your core loop works.
