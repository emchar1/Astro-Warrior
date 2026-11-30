extends Enemy
class_name EnemyLittleGreenMan

# PROPERTIES

const SCREEN_MARGIN = 20.0
const BOUNCE_SPEED_COEFFICIENT = 2.0
const MAX_BOUNCES = 4
const MAX_BULLETS = 6
const ENEMY_BULLET = preload("res://scenes/enemy_bullet.tscn")

var bounces: int = 0
var screen_bounds: Rect2
var player_on_left: bool = false


# FUNCTIONS

func _init() -> void:
	scene = preload("res://enemy/enemy_little_green_man.tscn")
	config = preload("res://resources/enemy_little_green_man.tres")


func _ready() -> void:
	await get_tree().process_frame
	
	screen_bounds = Rect2(
		SCREEN_MARGIN,
		0.0,
		GameState.screen_size.x - SCREEN_MARGIN,
		GameState.screen_size.y - SCREEN_MARGIN
	)
	
	if player:
		player_on_left = player.position.x < GameState.screen_size.x / 2
		
		if player_on_left:
			position.x = screen_bounds.size.x
		else:
			position.x = screen_bounds.position.x


func _move(_delta: float) -> void:
	if bounces < MAX_BOUNCES:
		if position.y >= screen_bounds.size.y:
			velocity.y = -enemy_config.speed * BOUNCE_SPEED_COEFFICIENT
			anim_sprite.speed_scale = BOUNCE_SPEED_COEFFICIENT
			bounces += 1
			
			await get_tree().create_timer(randf_range(0.0, 0.5)).timeout
			_shoot()
		elif position.y <= screen_bounds.position.y:
			velocity.y = enemy_config.speed
			anim_sprite.speed_scale = 1.0


func _shoot() -> void:
	for i in range(MAX_BULLETS):
		if is_dead:
			return
		
		var bullet_spacing := 60.0
		var enemy_bullet := ENEMY_BULLET.instantiate() as EnemyBullet
		
		if enemy_bullet == null:
			print("error")
			return
		
		enemy_bullet.position = position
		enemy_bullet.destination = Vector2(
			screen_bounds.position.x if player_on_left \
				else screen_bounds.size.x,
			(position.y - bullet_spacing * float(MAX_BULLETS) / 2) + \
				(i * bullet_spacing)
		)
		
		GameState.add_child_to_game_scene(enemy_bullet, "Extras")
