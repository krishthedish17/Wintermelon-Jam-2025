extends Node2D

@onready var body = $body
@onready var mask_label = $body/mask_label
@onready var sprite = $body/sprite
@onready var mask = $body/mask

const SPEED = 300.0
const JUMP_VELOCITY = -400.0

var current_mask: String = "none"
signal drop_followers

func _ready() -> void:
	current_mask = "none"
	mask_label.text = current_mask

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not body.is_on_floor():
		body.velocity += body.get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("ui_accept") and body.is_on_floor() && current_mask != "servant" && current_mask != "authority": 
		body.velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("ui_left", "ui_right")
	if direction:
		body.velocity.x = direction * SPEED
		if direction < 0:
			sprite.flip_h = true
		elif direction > 0:
			sprite.flip_h = false
	else:
		body.velocity.x = move_toward(body.velocity.x, 0, SPEED)


	body.move_and_slide()


func equip_mask(mask_id: String):
	current_mask = mask_id
	mask_label.text = current_mask
	mask.animation = current_mask

func get_mask() -> String:
	return current_mask

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("drop_followers"):
		drop_followers.emit() 
	animate()

func animate():
	if(body.velocity.x != 0.0):
		sprite.play("walk")
	else:
		sprite.play("idle")
	
	
