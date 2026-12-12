extends Node2D

@export var spawn_interval: float = 1.0
@export var player_scene: PackedScene
@export var enemy_scene: PackedScene

var player: Player
var score: int = 0
var combo: int = 0
var combo_timer: Timer

func _ready() -> void:
	randomize()
	player = player_scene.instantiate()
	add_child(player)
	player.position = Vector2(180, 560)

	combo_timer = Timer.new()
	combo_timer.one_shot = true
	add_child(combo_timer)
	combo_timer.timeout.connect(_reset_combo)

	var spawn_timer := get_node("SpawnTimer")
	spawn_timer.wait_time = spawn_interval
	spawn_timer.timeout.connect(_on_spawn_timeout)

func _on_spawn_timeout() -> void:
	var enemy := enemy_scene.instantiate()
	enemy.position = Vector2(randi_range(40, 320), -30)
	enemy.speed = randi_range(80, 160)
	enemy.move_pattern = randf_range(0, 2)
	enemy.died.connect(func(sv: int): add_score(sv, 1.0))
	add_child(enemy)

func _process(delta: float) -> void:
	var viewport_size := get_viewport_rect().size
	for child in get_children():
		if child is Bullet:
			if child.position.y < -20:
				child.queue_free()
		if child is Enemy:
			if child.position.y > viewport_size.y + 40:
				child.queue_free()

func _on_player_hit() -> void:
	pass

func add_score(value: int, combo_multiplier: float) -> void:
	score += value * combo_multiplier.to_int()

func _reset_combo() -> void:
	combo = 0
