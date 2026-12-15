extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if visible == false:
		return
	var text = ""
	for data_point :float in Appstate.cur_baton_state:
		text += str(data_point) + "\n"
	$Data.text = text
