extends Node2D

#export var allows one pedestal to be 3 different pedestals based on what string is assigned: authority, servant, or entertainer

@export var pedestal_type: String

@onready var sprite = $sprite

var player: Node2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	sprite.animation = pedestal_type

#switches mask and then blows up
func _on_area_entered(area: Area2D) -> void:
	var body = area.get_parent()
	var p = body.get_parent()
	if(p != null and p.is_in_group("player")):
		player = p
	



func _on_detector_area_exited(area: Area2D) -> void:
	var body = area.get_parent()
	var p = body.get_parent()
	if p == player:
		player = null


func _unhandled_input(event: InputEvent) -> void:
	if player == null:
		return
	if event.is_action_pressed("Interact"):
		SFX.play("mask")
		player.equip_mask(pedestal_type)
		queue_free()
