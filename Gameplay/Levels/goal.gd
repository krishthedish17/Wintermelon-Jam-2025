extends Area2D

@export var next_level_path: String

@onready var hitbox = $CollisionShape2D

var triggered = false

func _ready() -> void:
	pass

func _on_area_entered(area: Area2D) -> void:
	if triggered:
		return
	var body = area.get_parent()
	var p = body.get_parent()
	if(triggered == false && p.is_in_group("player")):
		SFX.play("win")
		Globals.level += 1
		triggered = true
		
	var next_level: String = "Level" + str(Globals.level)
	if p != null and p.is_in_group("player"):
		SceneManager.swap_scenes(SceneRegistry.levels[next_level],get_tree().root,get_tree().current_scene, "wipe_to_right")
