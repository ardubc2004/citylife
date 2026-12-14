extends Node2D
@export var character_scene: PackedScene
var character

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_character_button_pressed() -> void:
	character = character_scene.instantiate()
	add_child(character)
