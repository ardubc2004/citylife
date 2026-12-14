extends Node2D
@export var slot_selection_scene: PackedScene
var slot_selection

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

# Depending on whether "New Game" or "Load Game" was pressed, create "SlotSelection"
# scene with a different "mode" variable. 
func _on_new_game_button_pressed() -> void:
	slot_selection = slot_selection_scene.instantiate()
	add_child(slot_selection)
	get_node("SlotSelection").mode = "new"
	get_node("SlotSelection").call("_ready")
	

func _on_load_game_button_pressed() -> void:
	slot_selection = slot_selection_scene.instantiate()
	add_child(slot_selection)
	get_node("SlotSelection").mode = "load"
	get_node("SlotSelection").call("_ready")
