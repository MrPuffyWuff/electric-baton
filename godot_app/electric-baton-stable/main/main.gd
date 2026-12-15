extends Control


var elapsed_time : float = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	elapsed_time += delta

func _input(event: InputEvent) -> void:
	#if event is InputEventJoypadButton:
		#print(event)
		#print(elapsed_time)
		#elapsed_time = 0
	#if event is InputEventJoypadMotion:
		##print(event)
		#pass
	pass
