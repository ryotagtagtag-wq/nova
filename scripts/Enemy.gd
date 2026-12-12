class_name Enemy

extends Area2D

signal died(score_value: int)

@export var speed: float = 120.0
@export var hp: int = 1
@export var score_value: int = 10
@export var move_pattern: float = 0.0

var move_timer: Timer
var direction: float = 1.0

func _ready() -> void:
	move_timer = get_node("MoveTimer")
	move_timer.timeout.connect(_on_move_timeout)
	body_entered.connect(_on_body_entered)
	var shape := RectangleShape2D.new()
	shape.size = Vector2(26, 26)
	get_node("CollisionShape2D").shape = shape

func _process(delta: float) -> void:
	position.y += speed * delta
	if move_pattern > 0:
		position.x += sin(position.y * 0.02 + move_pattern) * 40 * delta
	if position.y > get_viewport_rect().size.y + 40:
		queue_free()

func _on_move_timeout() -> void:
	direction *= -1

func take_damage(dmg: int) -> void:
	hp -= dmg
	if hp <= 0:
		died.emit(score_value)
		queue_free()

func _on_body_entered(body: Node2D) -> void:
	if body.get_class() == "Bullet":
		take_damage(body.damage)
		body.queue_free()
