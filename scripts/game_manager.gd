extends Node

# Cozy Keep — Game Manager (singleton)
# Holds global game state: time, crop registry, player inventory placeholder.

class_name GameManager

# --- Time ---
var day_length_seconds: float = 600.0      # 10 minutes per day
var time_of_day: float = 0.0               # 0..1 (0 = sunrise, 0.5 = noon, 1 = sunrise again)
var day: int = 1

# --- Crop registry: seed_id -> crop data ---
var crops: Dictionary = {
	"carrot": {
		"name": "Carrot",
		"growth_time": 30.0,       # seconds to mature
		"stages": 4,
		"seed_cost": 1,
		"sell_price": 5,
		"color": Color(0.9, 0.3, 0.3)
	},
	"potato": {
		"name": "Potato",
		"growth_time": 45.0,
		"stages": 4,
		"seed_cost": 1,
		"sell_price": 7,
		"color": Color(0.8, 0.7, 0.4)
	},
	"pumpkin": {
		"name": "Pumpkin",
		"growth_time": 90.0,
		"stages": 5,
		"seed_cost": 3,
		"sell_price": 20,
		"color": Color(1.0, 0.5, 0.1)
	}
}

# --- Player inventory (placeholder; expand later) ---
var inventory: Dictionary = {
	"carrot_seeds": 10,
	"potato_seeds": 10,
	"pumpkin_seeds": 5
}

var selected_seed: String = "carrot"

signal time_changed(time_of_day)
signal day_changed(day)
signal inventory_changed()

func _ready() -> void:
	# Register this singleton so scenes can find it
	pass

func _process(delta: float) -> void:
	time_of_day += delta / day_length_seconds
	if time_of_day >= 1.0:
		time_of_day = 0.0
		day += 1
		day_changed.emit(day)
	time_changed.emit(time_of_day)

func get_crop_data(seed_id: String) -> Dictionary:
	return crops.get(seed_id, {})

func has_seed(seed_id: String, amount: int = 1) -> bool:
	var key = seed_id + "_seeds"
	return inventory.get(key, 0) >= amount

func consume_seed(seed_id: String, amount: int = 1) -> void:
	var key = seed_id + "_seeds"
	inventory[key] = max(0, inventory.get(key, 0) - amount)
	inventory_changed.emit()

func add_seed(seed_id: String, amount: int = 1) -> void:
	var key = seed_id + "_seeds"
	inventory[key] = inventory.get(key, 0) + amount
	inventory_changed.emit()
