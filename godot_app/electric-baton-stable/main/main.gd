extends Control
const LIGHT_THEME = preload("uid://dvc6015gqcj0e")
const DARK_THEME = preload("uid://5d5lb2hcjtul")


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
	if event is InputEventJoypadMotion:
		print(1)
		Appstate.cur_baton_state[float(event.axis)] = event.axis_value

func _on_apply_pressed() -> void:
	Appstate.is_dark_mode = $SettingPanel/DarkModeToggle.button_pressed
	Appstate.is_debug_mode = $SettingPanel/DebugModeToggle.button_pressed
	set_ui_color(Appstate.is_dark_mode)
	$DebugPanel.visible = Appstate.is_debug_mode

func set_ui_color(is_dark : bool) -> void:
	var theme : Theme = LIGHT_THEME
	if is_dark:
		theme = DARK_THEME
	self.theme = theme


func _on_settings_button_pressed() -> void:
	$SettingPanel.visible = not $SettingPanel.visible
	$SettingPanel/DarkModeToggle.button_pressed = Appstate.is_dark_mode
	$SettingPanel/DebugModeToggle.button_pressed = Appstate.is_debug_mode
