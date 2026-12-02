extends Area2D
class_name EnemyBullet

# PROPERTIES

enum Type { 
	MAIN, LASER
}

@export var speed: float = 100.0

@onready var sprite = $Sprite2D
@onready var collision = $CollisionShape2D
@onready var notifier = $VisibleOnScreenNotifier2D

var type: Type = Type.MAIN
var destination: Vector2
var direction: Vector2


# FUNCTIONS

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	match type:
		Type.MAIN:
			sprite.texture.region = Rect2(88.0, 27.0, 6.0, 6.0)
			collision.shape.size = Vector2(6.0, 6.0)
			notifier.rect = Rect2(-3.0, -3.0, 6.0, 6.0)
			sprite.scale.y = 1.0
			collision.scale.y = 1.0
			notifier.scale.y = 1.0
			speed = 100.0
			direction = position.direction_to(destination)
		Type.LASER:
			sprite.texture.region = Rect2(18.0, 17.0, 8.0, 16.0)
			collision.shape.size = Vector2(8.0, 16.0)
			notifier.rect = Rect2(-4.0, -8.0, 8.0, 16.0)
			sprite.scale.y = 2.0
			collision.scale.y = 2.0
			notifier.scale.y = 2.0
			speed = 160.0


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	match type:
		Type.MAIN:
			_move_past_destination(delta)
		Type.LASER:
			_move_downscreen(delta)


func _move_past_destination(delta: float) -> void:
	if direction == null:
		return
	
	# Proceeds past destination
	position += direction * speed * delta


func _move_downscreen(delta: float) -> void:
	position.y += speed * delta


# Unused - Makes bullet stop at player, which looks awkward.
func _move_toward_destination(delta: float) -> void:
	# Stops at destination
	position = position.move_toward(destination, speed * delta)


# SIGNAL CALLBACK FUNCTIONS

func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	queue_free()
