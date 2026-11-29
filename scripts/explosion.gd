extends Node2D
class_name Explosion

# PROPERTIES

enum Type {
	ACTOR, TILE, TILE_ASS, TILE_NEB
}

const ACTOR_EXPLOSION_SFX = preload("res://assets/sounds/enemy_kill.ogg")
const TILE_EXPLOSION_SFX = preload("res://assets/sounds/tile_destroy.ogg")

@onready var anim_sprite = $AnimatedSprite2D
@onready var audio_stream = $AudioStreamPlayer

var type: Type = Type.ACTOR
var should_silence: bool = false


# FUNCTIONS

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	hide()


func activate(_position: Vector2, _scale: Vector2 = Vector2.ONE) -> void:
	position = _position
	scale = _scale
	
	match type:
		Type.ACTOR:
			anim_sprite.animation = "actor"
			audio_stream.stream = ACTOR_EXPLOSION_SFX
		Type.TILE:
			anim_sprite.animation = "tile"
			audio_stream.stream = TILE_EXPLOSION_SFX
		Type.TILE_ASS:
			anim_sprite.animation = "tile_ass"
			audio_stream.stream = TILE_EXPLOSION_SFX
	
	show()
	
	anim_sprite.play()
	
	if not should_silence:
		audio_stream.play()


func _on_animated_sprite_2d_animation_finished() -> void:
	hide()
	await get_tree().create_timer(1.0).timeout
	
	if is_instance_valid(self):
		queue_free()
