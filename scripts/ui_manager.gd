extends CanvasLayer

# Cozy Keep — UI Manager
# HUD: day/clock, selected seed, inventory counts, interact hint.

@onready var day_label: Label = get_node("DayLabel")
@onready var time_label: Label = get_node("TimeLabel")
@onready var seed_label: Label = get_node("SeedLabel")
@onready var inventory_label: Label = get_node("InventoryLabel")
@onready var hint_label: Label = get_node("HintLabel")

func _ready() -> void:
	# Hook into GameManager signals
	GameManager.time_changed.connect(_on_time_changed)
	GameManager.day_changed.connect(_on_day_changed)
	GameManager.inventory_changed.connect(_on_inventory_changed)

	_refresh_all()

func _on_time_changed(time_of_day: float) -> void:
	var minutes = int(time_of_day * 24 * 60)
	var h = minutes / 60
	var m = minutes % 60
	time_label.text = "%02d:%02d" % [h, m]

	# Simple day/night tint could go here

func _on_day_changed(day: int) -> void:
	day_label.text = "Day %d" % [day]

func _on_inventory_changed() -> void:
	_refresh_all()

func _refresh_all() -> void:
	var gm = GameManager
	var seed = gm.selected_seed
	var count = gm.inventory.get(seed + "_seeds", 0)
	seed_label.text = "Seed: %s (%d)" % [seed, count]

	var inv = []
	for key in gm.inventory.keys():
		if gm.inventory[key] > 0:
			inv.push("%s x%d" % [key, gm.inventory[key]])
	inventory_label.text = inv.join(", ")

	hint_label.text = "E: Interact  |  1-3: Select seed  |  WASD: Move"

func _process(delta: float) -> void:
	# Allow switching seeds with number keys
	var seeds = ["carrot", "potato", "pumpkin"]
	for i in range(1, 4):
		if Input.is_key_just_pressed(KEY_1 + (i - 1)):
			GameManager.selected_seed = seeds[i - 1]
			_refresh_all()
