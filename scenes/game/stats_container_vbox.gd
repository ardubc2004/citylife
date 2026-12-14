extends VBoxContainer
var player: Node
var player_stats: Dictionary
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	player = get_node("/root/Main/Player")
	player_stats = player.stats
	for stat in player_stats:
		var node = get_node("%s_label" %stat)
		var stat_value = player_stats.get(stat)	
		node.text = (stat + ": " + var_to_str(stat_value))


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
