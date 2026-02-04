extends Node2D

@onready var body: CharacterBody2D = $body
@onready var hitbox: CollisionShape2D = $body/hitbox
@onready var sprite = $body/sprite

const SPEED := 100.0
const FOLLOW_DIST := 24.0  # tune (in pixels)

var player: Node2D = null
var follow := false
var mask: String = "none"
var player_in_range := false
var is_following := false
var is_anchored := false


func _physics_process(delta: float) -> void:
	# gravity (only if your NPC is meant to be a physical body)
	if not body.is_on_floor() and not hitbox.disabled:
		body.velocity += body.get_gravity() * delta
	
	# If player left range, don't keep using stale refs
	if not player_in_range:
		player = null
		mask = "none"
		follow = false

	# Update mask from player (only while in range)
	if player_in_range and player != null:
		mask = String(player.get_mask())
	else:
		mask = "none"

	# Defaults
	follow = false
	body.velocity.x = 0.0
	hitbox.set_deferred("disabled", false)

	match mask:
		"authority":
			# you said authority is "noticeable": NPC blocks (or reacts) — keep blocking
			# If you want NPC to block, disabled must be false.
			hitbox.set_deferred("disabled", false)
			body.velocity.x = 0.0
			sprite.play("idle")

		"servant":
			# servant can walk past NPCs -> NPC should NOT block
			hitbox.set_deferred("disabled", true)
			body.velocity.x = 0.0
			sprite.play("idle")

		"entertainer":
			# ghost follower: no blocking
			

			if is_anchored:
				body.velocity.x = 0.0
				hitbox.set_deferred("disabled", false)
				sprite.play("idle")
			else:
				is_following = true
				hitbox.set_deferred("disabled", false)
				var target_x: float = player.body.global_position.x - FOLLOW_DIST * sign(player.body.global_position.x - body.global_position.x)
				var dir: float = sign(target_x - body.global_position.x)
				body.velocity.x = dir * SPEED
				sprite.play("walk")
				if abs(target_x - body.global_position.x) < 2.0:
					body.velocity.x = 0
			_anti_squish()
				


		_:
			# none: blocks and does nothing
			hitbox.set_deferred("disabled", false)
			body.velocity.x = 0.0
			sprite.play("idle")

	body.move_and_slide()
	


func _on_mask_detected(area: Area2D) -> void:
	var area_owner := area.get_parent()          # player's Area2D parent (likely player's body)
	var p := area_owner.get_parent()             # player's Node2D root
	if p != null and p.is_in_group("player"):
		player = p
		if not player.drop_followers.is_connected(_on_player_drop):
			player.drop_followers.connect(_on_player_drop)
		player_in_range = true
		mask = String(player.get_mask())
		if mask != "entertainer":
			is_anchored = false
			is_following = false


func _on_mask_left(area: Area2D) -> void:
	var area_owner := area.get_parent()
	var p := area_owner.get_parent()
	if p != null and p.is_in_group("player"):
		player_in_range = false
		mask = "none"
		player = null
		follow = false

func _on_player_drop():
	if mask == "entertainer":
		is_anchored = true
		is_following = false
		body.velocity.x = 0.0

func _anti_squish() -> void:
	for i in body.get_slide_collision_count():
		var col := body.get_slide_collision(i)
		var other := col.get_collider()
		if other != null and other.is_in_group("player_body"):
			# push NPC to a safe side position
			var push_dir: float =  sign(body.global_position.x - other.global_position.x)
			if push_dir == 0:
				push_dir = 1
			body.global_position.x = other.global_position.x + push_dir * 24.0
			body.velocity = Vector2.ZERO
			return
