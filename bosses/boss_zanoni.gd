extends Boss
class_name BossZanoni

# PROPERTIES

@onready var shield_nodes = $Hurtboxes
@onready var attack_timer = $AttackTimer

var shields: Array[BossShield] = []
var dip_count: int = 0


# FUNCTIONS

func _init() -> void:
	scene = preload("res://bosses/boss_zanoni.tscn")
	config = preload("res://resources/boss_zanoni.tres")


func _ready() -> void:
	for node in shield_nodes.get_children():
		if node is BossShield:
			node.can_target = false
			
			match node.shield_number:
				1:
					node.did_die.connect(_enable_shield.bind(3))
				2:
					node.did_die.connect(_enable_shield.bind(4))
				3, 4:
					node.did_die.connect(_enable_shield5)
				5:
					node.did_damage.connect(flash_white)
					node.did_die.connect(die)
			
			shields.append(node)


func move(delta: float) -> void:
	super.move(delta)
	
	match move_type:
		MoveType.ATTACK1:
			if not is_instance_valid(player):
				return
			
			var texture = sprite.texture
			
			if texture == null:
				return
			
			var sprite_height = texture.region.size.y
			var dir := position.direction_to(player.position)
			
			if position.y <= sprite_height / 2 + 2:
				# Downward movement
				if dip_count % 4 == 0 or dip_count % 4 == 3:
					velocity.x = boss_config.speed * dir.x * 2
				else:
					velocity.x = 0
				
				velocity.y = boss_config.speed
			elif position.y >= sprite_height:
				# Upward movement
				velocity.y = -boss_config.speed
				dip_count += 1
			
			# Enable shield targeting
			for shield in shields:
				if is_instance_valid(shield) and not shield.can_target \
				and (shield.shield_number == 1 or shield.shield_number == 2):
					shield.can_target = true
		MoveType.ATTACK2:
			pass


func _enable_shield(num: int) -> void:
	var active_shield: BossShield
	var possible_shields = shields.filter(
		func(shield):
			return is_instance_valid(shield) and shield.shield_number == num
	)
	
	if possible_shields.is_empty():
		return
	
	active_shield = possible_shields[0] as BossShield
	
	if active_shield != null:
		active_shield.can_target = true


func _enable_shield5() -> void:
	var shield5: BossShield
	
	for shield in shields:
		if is_instance_valid(shield) and not shield.is_dead:
			if shield.shield_number != 5:
				return
			
			shield5 = shield
	
	shield5.can_target = true
	attack_timer.wait_time = 0.5


# SIGNAL CALLBACK FUNCTIONS

func _on_attack_timer_timeout() -> void:
	if not is_instance_valid(player):
		return
	
	if move_type != MoveType.ATTACK1:
		return
	
	for shield in shields:
		if is_instance_valid(shield) and not shield.is_dead:
			shield.attack(player.position)


func _on_attack_spread_timer_timeout() -> void:
	if not is_instance_valid(player):
		return
	
	if move_type != MoveType.ATTACK1:
		return
	
	for shield in shields:
		if is_instance_valid(shield) and not shield.is_dead \
		and shield.can_target and shield.shield_number == 5:
			shield.attack_spread(player.position)
