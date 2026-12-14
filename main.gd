extends Node
@export var player_scene: PackedScene
@export var main_menu_scene: PackedScene
@export var game_scene: PackedScene
var player
var main_menu
var game
var current_slot
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#var dir = DirAccess.open("user://")
	#var msg = dir.remove("user://savegame.save")
	#print(msg)
	#load_game()
	#print("game loaded")
	main_menu = main_menu_scene.instantiate()
	add_child(main_menu)
	get_tree().set_auto_accept_quit(false)
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

# When a save slot button is pressed, if SlotSelection was opened via "New Game",
# delete the old save file, create the player and the game.
# If SlotSelection was opened via "Load Game", load the game instead.
func _on_slot_button_pressed(slot: int, mode: String):
	game = game_scene.instantiate()
	current_slot = slot
	print(slot)
	
	if mode == "new":
		var dir = DirAccess.open("user://")
		var msg = dir.remove("user://savegame%s.save" %slot)
		print(msg)
		player = player_scene.instantiate()
		add_child(player)
		add_child(game)
		
	if mode == "load":
		load_game(slot)
		if get_node("Player") == null:
			return
		add_child(game)
		
	get_node("MainMenu").queue_free()

func _notification(what):
	if what == NOTIFICATION_WM_CLOSE_REQUEST:
		save_game(current_slot)
		print("game saved")
		get_tree().quit() 

func save_game(save_slot):
	var save_file = FileAccess.open(("user://savegame%s.save" %save_slot), FileAccess.WRITE)
	var save_nodes = get_tree().get_nodes_in_group("Persist")
	for node in save_nodes:
		if node.scene_file_path.is_empty():
			print("persistent node '%s' is not an instantiated scene, skipped" % node.name)
			continue
		
		if !node.has_method("save"):
			print("persistent node '%s' is missing a save() function, skipped" % node.name)
			continue
		
		var node_data = node.call("save")
		var json_string = JSON.stringify(node_data)
		save_file.store_line(json_string)
	save_file.close()
	
func load_game(save_slot):
	if not FileAccess.file_exists("user://savegame%s.save" %save_slot):
		return
	
	var save_nodes = get_tree().get_nodes_in_group("Persist")
	for i in save_nodes:
		i.queue_free()
		
	var save_file = FileAccess.open(("user://savegame%s.save" %save_slot), FileAccess.READ)
	while save_file.get_position() < save_file.get_length():
		var json_string = save_file.get_line()
		
		var json = JSON.new()
		
		var parse_result = json.parse(json_string)
		if not parse_result == OK:
			print("JSON Parse Error: ", json.get_error_message(), " in ", json_string, " at line ", json.get_error_line())
			continue
		var node_data = json.data
		
		var new_object = load(node_data["filename"]).instantiate()
		get_node(node_data["parent"]).add_child(new_object)
		
		for i in node_data.keys():
			if i == "filename" or i == "parent":
				continue
			new_object.set(i, node_data[i])
	save_file.close()
			
