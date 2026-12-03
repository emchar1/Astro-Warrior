extends Boss
class_name BossNebiros

# PROPERTIES

enum AttackPattern { 
	ATTACK_5, ATTACK_2_3, ATTACK_1_4
}

@onready var shields_nodes = $Hurtboxes
@onready var attack_timer = $AttackTimer

var shields: Array[BossShield] = []
var selected_shield: BossShield
var attack_pattern: AttackPattern = AttackPattern.ATTACK_5
var final_shield: bool = false


# FUNCTIONS

func _init() -> void:
	scene = preload("res://bosses/boss_nebiros.tscn")
	config = preload("res://resources/boss_nebiros.tres")


func _ready() -> void:
	for node in shields_nodes.get_children():
		if node is BossShield:
			node.can_target = false
			node.did_die.connect(_assign_selected_shield)
			
			if node.shield_number == 5:
				node.did_damage.connect(flash_white)
				node.did_die.connect(die)
			else:
				node.did_die.connect(_enable_shield5)
			
			shields.append(node)
	
	_assign_selected_shield()
	
	if is_instance_valid(player):
		player.position_changed.connect(_on_player_position_changed)


func move(delta: float) -> void:
	super.move(delta)
	
	match move_type:
		MoveType.ATTACK1:
			if not is_instance_valid(player):
				return
			
			var texture = sprite.texture
			
			if texture == null:
				return
			
			var half_width = sprite.texture.region.size.x / 4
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
					if shield.shield_number != 5:
						shield.can_target = true
			
			if final_shield:
				var dir := position.direction_to(player.position)
				
				move_type = MoveType.ATTACK2
				velocity = Vector2(
					boss_config.speed,
					boss_config.speed * sign(dir.x)
				)
		MoveType.ATTACK2:
			var lr_margin := 32.0
			var drop_limit := 20.0
			
			if position.y > sprite.texture.region.size.y / 2 + drop_limit:
				velocity.y = -boss_config.speed * 0.5
			elif position.y < sprite.texture.region.size.y / 2:
				velocity.y = boss_config.speed * 2
			
			if position.x < lr_margin:
				velocity.x = boss_config.speed
			elif position.x > GameState.screen_size.x - lr_margin:
				velocity.x = -boss_config.speed


func _get_shield(num: int) -> BossShield:
	var active_shield: BossShield
	var possible_shields = shields.filter(
		func(shield):
			return is_instance_valid(shield) and not shield.is_dead \
			and shield.shield_number == num
	)
	
	if possible_shields.is_empty():
		return
	
	active_shield = possible_shields[0] as BossShield
	
	return active_shield


func _assign_selected_shield():
	shields = shields.filter(
		func(shield):
			return is_instance_valid(shield) and not shield.is_dead
	)
	
	if not shields.is_empty():
		selected_shield = shields.pick_random()


func _enable_shield5() -> void:
	var shield5: BossShield
	
	for shield in shields:
		if is_instance_valid(shield) and not shield.is_dead:
			if shield.shield_number != 5:
				return
			
			shield5 = shield
	
	if shield5 != null:
		final_shield = true
		shield5.can_target = true
		attack_timer.wait_time = 0.35


func _on_player_position_changed(new_position: Vector2) -> void:
	for shield in shields:
		if is_instance_valid(shield) and not shield.is_dead:
			shield.player_position = new_position


# SIGNAL CALLBACK FUNCTIONS

func _on_attack_timer_timeout() -> void:
	if not is_instance_valid(player):
		return
	
	if move_type != MoveType.ATTACK1 and move_type != MoveType.ATTACK2:
		return
	
	_increment_attack_pattern()
	
	for shield in shields:
		if is_instance_valid(shield) and not shield.is_dead:
			if shield.shield_number == 5:
				if shield.can_target \
				or attack_pattern == AttackPattern.ATTACK_5:
					shield.attack_laser(60.0)
			else:
				if attack_pattern == AttackPattern.ATTACK_2_3 \
				and (shield.shield_number == 2 or shield.shield_number == 3):
					shield.attack_laser(30.0)
				
				if attack_pattern == AttackPattern.ATTACK_1_4 \
				and (shield.shield_number == 1 or shield.shield_number == 4):
					shield.attack_laser(40.0)


func _increment_attack_pattern() -> void:
	attack_pattern = ((attack_pattern + 1) % AttackPattern.size()) \
	as AttackPattern
	
	match attack_pattern:
		AttackPattern.ATTACK_2_3:
			if _get_shield(2) == null and _get_shield(3) == null:
				attack_pattern = AttackPattern.ATTACK_1_4
		AttackPattern.ATTACK_1_4:
			if _get_shield(1) == null and _get_shield(4) == null:
				attack_pattern = AttackPattern.ATTACK_5
