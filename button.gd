extends Button
@export var player_scene: PackedScene
var player

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func _pressed() -> void:
	player = player_scene.instantiate()
	get_parent().add_child(player)
