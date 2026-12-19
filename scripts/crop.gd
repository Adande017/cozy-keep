extends Node2D

# Cozy Keep — Crop
# A growing plant placed on a FarmTile. Progresses through stages over time.

var seed_id: String = ""
var crop_data: Dictionary = {}
var growth_time: float = 30.0
var stages: int = 4
var current_stage: int = 0
var is_mature: bool = false

var timer: float = 0.0
var sprite: Sprite2D

func setup(seed_id: String, data: Dictionary) -> void:
	this.seed_id = seed_id
	crop_data = data
	growth_time = data.get("growth_time", 30.0)
	stages = data.get("stages", 4)
	current_stage = 0
	is_mature = false
	timer = 0.0

	sprite = get_node("Sprite2D")
	var color = data.get("color", Color.WHITE)
	sprite.modulate = color
	_update_visual()

func _process(delta: float) -> void:
	if is_mature:
		return

	timer += delta
	var progress = timer / growth_time
	var target_stage = int(progress * stages)
	target_stage = clamp(target_stage, 0, stages - 1)

	if target_stage > current_stage:
		current_stage = target_stage
		_update_visual()

	if progress >= 1.0:
		is_mature = true
		_update_visual()

func _update_visual() -> void:
	if sprite == null:
		return
	# Simple visual: grow scale with stage
	var scale = 0.4 + (0.15 * current_stage)
	sprite.scale = Vector2(scale, scale)
	# Tint brighter as it matures
	var maturity = current_stage / max(1, stages - 1)
	sprite.modulate = crop_data.get("color", Color.WHITE) * (0.6 + 0.4 * maturity)
