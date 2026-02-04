extends Node2D

#possible door types are authority and servant (e.g no authority/peasant doors, entertainers cannot use doors for they are too noticeable)

@export var door_type: String

@onready var hitbox = $body/hitbox
@onready var sprite = $body/sprite

var opener: Node2D = null

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	


func _on_mask_detected(area: Area2D) -> void:
	var body = area.get_parent()
	var p = body.get_parent()
	if(p == null or not p.is_in_group("player")):
		return
	if(p.get_mask() == door_type):
		opener = p
		SFX.play("door")
		sprite.play("open")
		hitbox.set_deferred("disabled", true)
			


func _on_mask_left(area: Area2D) -> void:
	var body = area.get_parent()
	var p = body.get_parent()
	
