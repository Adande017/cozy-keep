extends Node2D

# Cozy Keep — FarmTile
# A tilled soil slot. Can be planted on; shows growth state via child Crop.

@export var tillable: bool = true
@export var texture_tilled: Texture2D
@export var texture_grass: Texture2D

var is_tilled: bool = false
var crop_node: Crop = null

var sprite: Sprite2D

func _ready() -> void:
	sprite = get_node("Sprite2D")
	_set_visual(is_tilled)

func interact(by: Vector2) -> void:
	if not tillable:
		return

	# Already tilled and empty -> plant
	if is_tilled and crop_node == null:
		_try_plant()
		return

	# Not tilled -> till it
	if not is_tilled:
		is_tilled = true
		_set_visual(true)
		return

func _try_plant() -> void:
	var gm = GameManager
	if gm == null:
		return

	var seed = gm.selected_seed
	if not gm.has_seed(seed):
		print("No seeds for: ", seed)
		return

	var crop_data = gm.get_crop_data(seed)
	if crop_data.empty():
		return

	gm.consume_seed(seed)

	# Spawn crop
	var crop_scene = load("res://scenes/Crop.tscn")
	crop_node = crop_scene.instantiate()
	crop_node.setup(seed, crop_data)
	add_child(crop_node)
	crop_node.global_position = global_position

func harvest() -> bool:
	if crop_node == null:
		return false
	if not crop_node.is_mature:
		return false

	var gm = GameManager
	var data = gm.get_crop_data(crop_node.seed_id)
	# Give back produce (simplified: just return seeds for now)
	gm.add_seed(crop_node.seed_id, 1)

	crop_node.queue_free()
	crop_node = null
	is_tilled = true
	_set_visual(true)
	return true

func _set_visual(tilled: bool) -> void:
	if sprite == null:
		return
	if tilled and texture_tilled:
		sprite.texture = texture_tilled
	elif not tilled and texture_grass:
		sprite.texture = texture_grass
