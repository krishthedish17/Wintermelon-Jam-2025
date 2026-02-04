extends Node2D


@onready var hitbox = $body/hitbox
@onready var sprite = $body/sprite

var player: Node2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	


func _on_mask_detected(area: Area2D) -> void:
	player = area.get_parent()
	if(not player.is_in_group("player")):
		return
	else:
		if(player.current_mask == "servant"):
			sprite.play("pressed")
			


func _on_mask_left(area: Area2D) -> void:
	sprite.play("unpressed")
