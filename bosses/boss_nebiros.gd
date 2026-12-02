extends Boss
class_name BossNebiros

# PROPERTIES

@onready var shields_nodes = $Hurtboxes
@onready var shield5 = $Hurtboxes/BossShield5

var shields: Array[BossShield] = []
var selected_shield: BossShield


# FUNCTIONS

func _init() -> void:
	scene = preload("res://bosses/boss_nebiros.tscn")
	config = preload("res://resources/boss_nebiros.tres")


func _ready() -> void:
	for node in shields_nodes.get_children():
		if node is BossShield:
			shields.append(node)
	
	_assign_selected_shield()
	
	for shield in shields:
		shield.can_target = false
		shield.did_die.connect(_assign_selected_shield)
		
		if shield == shield5:
			shield.did_die.connect(_die)
		else:
			shield.did_die.connect(_enable_shield5)
	
	if is_instance_valid(player):
		player.position_changed.connect(_on_player_position_changed)


func _move(delta: float) -> void:
	super._move(delta)
	
	match move_type:
		MoveType.ATTACK1:
			if not is_instance_valid(player):
				return
			
			var texture = sprite.texture
			
			if texture == null:
				return
			
			var half_width = sprite.texture.region.size.x / 2
			var dist_to_player = selected_shield.x_distance_to_player()
			var direction = -sign(dist_to_player)
			var left_inbounds = position.x > half_width or direction >= 0
			var right_inbounds = position.x < GameState.screen_size.x \
			- half_width or direction <= 0
			
			if abs(dist_to_player) > 1.0:
				if left_inbounds and right_inbounds:
					velocity.x = boss_config.speed * direction
				else:
					velocity.x = 0.0
					_assign_selected_shield()
			else:
				velocity.x = 0.0
				_assign_selected_shield()
			
			# Enable shield targeting
			for shield in shields:
				if is_instance_valid(shield) and not shield.can_target:
					if shield != shield5:
						shield.can_target = true
		MoveType.ATTACK2:
			pass


func _assign_selected_shield():
	shields = shields.filter(
		func(shield):
			return is_instance_valid(shield) and not shield.is_dead
	)
	
	if not shields.is_empty():
		selected_shield = shields.pick_random()


func _enable_shield5() -> void:
	for shield in shields:
		if is_instance_valid(shield) and not shield.is_dead:
			if shield != shield5:
				return
	
	shield5.can_target = true


func _on_player_position_changed(new_position: Vector2) -> void:
	for shield in shields:
		if is_instance_valid(shield) and not shield.is_dead:
			shield.player_position = new_position


# SIGNAL CALLBACK FUNCTIONS

func _on_attack_timer_timeout() -> void:
	if not is_instance_valid(player):
		return
	
	if move_type != MoveType.ATTACK1:
		return
	
	for shield in shields:
		if is_instance_valid(shield) and not shield.is_dead:
			if shield == shield5:
				shield.attack_laser()
			else:
				shield.attack(player.position)
