extends TextureButton
signal slot_button_pressed
var mode
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
# When the button is pressed, signal to Main to either start a new save 
# or load an existing save
func _pressed():
	var main_node = get_node("/root/Main")
	slot_button_pressed.connect(main_node._on_slot_button_pressed)
	print ("button pressed %s" %mode)
	slot_button_pressed.emit(3, mode)
	
	
