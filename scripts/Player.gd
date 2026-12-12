extends Area2D

@export var speed: float = 300.0
@export var shoot_interval: float = 0.12
@export var hp: int = 3

var shoot_timer: Timer
var invincible: bool = false

func _ready() -> void:
	shoot_timer = get_node("ShootTimer")
	shoot_timer.wait_time = shoot_interval
	shoot_timer.timeout.connect(_shoot)

func _process(delta: float) -> void:
	var velocity := Vector2.ZERO
	if Input.is_action_pressed("ui_right") or Input.is_action_pressed("d"):
		velocity.x += 1.0
	if Input.is_action_pressed("ui_left") or Input.is_action_pressed("a"):
		velocity.x -= 1.0
	if Input.is_action_pressed("ui_down") or Input.is_action_pressed("s"):
		velocity.y += 1.0
	if Input.is_action_pressed("ui_up") or Input.is_action_pressed("w"):
		velocity.y -= 1.0

	if velocity.length() > 0:
		velocity = velocity.normalized()
	position += velocity * speed * delta

	position.x = clamp(position.x, 20, get_viewport_rect().size.x - 20)
	position.y = clamp(position.y, 20, get_viewport_rect().size.y - 20)

func _shoot() -> void:
	var bullet = Bullet.instantiate()
	bullet.position = position + Vector2(0, -24)
	get_parent().add_child(bullet)

func take_damage() -> void:
	if invincible:
		return
	hp -= 1
	invincible = true
	var tween := get_tree().create_tween()
	tween.tween_property(self, "modulate:a", 0.5, 0.1)
	tween.tween_property(self, "modulate:a", 1.0, 0.1)
	tween.tween_property(self, "modulate:a", 0.5, 0.1)
	tween.tween_property(self, "modulate:a", 1.0, 0.1)
	await tween.finished
	invincible = false
