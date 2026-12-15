extends Control

const TRACK_PATH : String = "res://assets/tracks/"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	for track_file in ResourceLoader.list_directory(TRACK_PATH):
		$MusicChoices.add_item(track_file)
	$MusicChoices.add_item('Add Custom Track')
	$MusicChoices.selected = -1


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_music_choices_item_selected(index: int) -> void:
	if index == $MusicChoices.item_count - 1:
		print('Add New')
		$FileDialog.popup_file_dialog()
		$MusicChoices.selected = 0


func _on_file_dialog_file_selected(path: String) -> void:
	var last_dir_idx = path.rfind("/") + 1
	print(path)
	$MusicChoices.remove_item($MusicChoices.item_count - 1)
	$MusicChoices.add_item(path.substr(last_dir_idx))
	$MusicChoices.selected = $MusicChoices.item_count - 1
	$MusicChoices.add_item('Add Custom Track')
