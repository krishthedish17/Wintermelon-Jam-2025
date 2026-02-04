extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if(Input.is_action_just_pressed("Restart")):
		restart_level()

func restart_level():
	var level = Globals.level
	var levelName: String = "Level" + str(Globals.level)
	print(levelName)
	SceneManager.swap_scenes(SceneRegistry.levels[levelName],get_tree().root,get_tree().current_scene, "wipe_to_right")	
