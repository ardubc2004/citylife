extends Node
var stats = {"fortitude": 0, "prudence": 0, "temperance": 0, "justice": 0}
var skills = {"test_skill": 0, "test_skill2": 0}
var traits = ["testTrait", "testTrait2"]

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func save():
	var save_dict = {
			"filename": scene_file_path,
			"parent": get_parent().get_path(),
			"stats": stats,
			"skills": skills,
			"traits": traits
			}
	return save_dict
