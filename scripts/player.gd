extends CharacterBody2D

# Cozy Keep — Player
# WASD movement, sprite facing, E to interact (till/plant/harvest).

@export var speed: float = 300.0
@export var interact_range: float = 64.0
@export var interact_key: String = "ui_accept"   # Space/Enter by default

var velocity: Vector2 = Vector2.ZERO
var facing: Vector2 = Vector2.DOWN
var sprite: Sprite2D
var interaction_area: Area2D

func _ready() -> void:
	sprite = get_node("Sprite2D")
	interaction_area = get_node("InteractionArea2D")

	# Make sure GameManager autoload exists
	if not GameManager.is_instance_valid(5):
		print("Cozy Keep: Add GameManager as an Autoload singleton named 'GameManager' in Project Settings > Autoload.")

func _physics_process(delta: float) -> void:
	var input_dir = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	velocity = input_dir * speed

	if input_dir != Vector2.ZERO:
		facing = input_dir
		# Flip sprite horizontally when moving left
		sprite.flip_h = input_dir.x < 0

	move_and_slide()

	# Update interaction area position relative to facing
	var offset = facing * 40.0
	interaction_area.position = offset

	# Interact
	if Input.is_action_just_pressed(interact_key):
		_interact()

func _interact() -> void:
	var bodies = interaction_area.get_overlapping_bodies()
	var nearest: Node2D = null
	var nearest_dist: float = interact_range

	for body in bodies:
		if body.has_method("interact"):
			var dist = position.distance_to(body.global_position)
			if dist < nearest_dist:
				nearest_dist = dist
				nearest = body

	if nearest:
		nearest.interact(global_position)
