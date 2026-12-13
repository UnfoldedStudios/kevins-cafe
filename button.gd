extends Button

enum Type {
	RESUME,
	CHANGE_SCENE,
	QUIT
}

@export var type : Type = Type.CHANGE_SCENE
@export_file_path("*.tscn") var scene_path : String
@export var player : Player
@export var stop_music : bool
@export var play_music : bool

func _on_pressed():
	match type:
		Type.RESUME:
			player.escape_menu.visible = false
		Type.CHANGE_SCENE:
			get_tree().change_scene_to_file(scene_path)
			if stop_music:
				Music.stop()
			if play_music:
				Music.play()
		Type.QUIT:
			get_tree().quit()
