extends Node2D
@export var game_scene: PackedScene
var game
signal game_signal
var mode

# Pass the "mode" variable to each save slot button
func _ready() -> void:
	for button in get_tree().get_nodes_in_group("slot_selection_buttons"):
		print(mode)
		button.mode = mode


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_back_button_pressed() -> void:
	queue_free()
		
