extends Node2D
class_name GameScene

# PROPERTIES

const TITLE_SCENE = preload("res://scenes/title.tscn")
const LEVEL1_SCENE = preload("res://scenes/level_1.tscn")
const LEVEL2_SCENE = preload("res://scenes/level_2.tscn")
const LEVEL3_SCENE = preload("res://scenes/level_3.tscn")
const PLAYER_SCENE = preload("res://scenes/player.tscn")
const DRONE_SCENE = preload("res://scenes/drone.tscn")

# Node Properties
@onready var camera = $Camera2D
@onready var enemies = $Enemies
@onready var extras = $Extras
@onready var powerup_manager = %PowerupManager

# HUD Properties
@onready var hud = $Hud
@onready var game_over_hud = $GameOverHud
@onready var game_over_score_label = $GameOverHud/Control/ScoreLabel
@onready var boss_warning_hud = $BossWarningHud
@onready var warning_label = $BossWarningHud/Control/WarningLabel
@onready var boss_name_label = $BossWarningHud/Control/BossLabel
@onready var blink_timer = $BossWarningHud/BlinkTimer

# Sound Properties
@onready var boss_stream = $BossAudioStreamPlayer
@onready var death_stream = $DeathAudioStreamPlayer
@onready var game_over_stream = $GameOverAudioStreamPlayer

# Camera Properties
var camera_base_offset: Vector2
var shake_amount := 0.0

# Level Properties
var level: LevelBase
var player: Player
var drone1: Drone
var drone2: Drone


# FUNCTIONS

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var current_scene: PackedScene
	
	match GameState.current_level:
		1:
			current_scene = LEVEL1_SCENE
		2:
			current_scene = LEVEL2_SCENE
		3:
			current_scene = LEVEL3_SCENE
		_:
			push_error("GameScene: Invalid level: ", GameState.current_level)
			current_scene = LEVEL1_SCENE
	
	setup_player()
	setup_level(current_scene)


func setup_player() -> void:
	player = PLAYER_SCENE.instantiate()
	drone1 = DRONE_SCENE.instantiate()
	drone2 = DRONE_SCENE.instantiate()
	
	drone1.player = player
	drone2.player = player
	
	add_child(player)
	add_child(drone1)
	add_child(drone2)
	
	player.did_die.connect(player_did_die)
	player.setup(powerup_manager)
	player.position = Vector2(
		GameState.screen_size.x / 2, 
		GameState.screen_size.y / 1.25
	)
	
	if powerup_manager.drone_count == 1:
		if not drone1.is_unlocked:
			drone1.unlock(Player.TRAIL_LENGTH)
	elif powerup_manager.drone_count == 2:
		if not drone1.is_unlocked:
			drone1.unlock(Player.TRAIL_LENGTH)
		if not drone2.is_unlocked:
			drone2.unlock(Player.TRAIL_LENGTH * 2)


func setup_level(scene: PackedScene) -> void:
	if scene == null:
		return
	
	level = scene.instantiate()
	
	level.boss_triggered.connect(approach_boss)
	level.did_request_screen_shake.connect(start_screen_shake)
	level.powerup_collected.connect(collect_powerup)
	level.boss_defeated.connect(did_defeat_boss)
	
	add_child(level)
	
	camera_base_offset = camera.offset
	level.setup(player, powerup_manager)
	boss_name_label.text = "DESTROY\n" + level.boss_name
	hud.change_icon(powerup_manager.bullet_type)
	GameState.current_level = level.level_number
	
	await get_tree().create_timer(3.0).timeout
	
	if is_instance_valid(self):
		hud.show()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if shake_amount > 0.0:
		camera.offset = camera_base_offset + Vector2(
			randf_range(-shake_amount, shake_amount),
			randf_range(-shake_amount, shake_amount)
		)
	
	# DEBUG: - Debug purposes.
	if level.debug_checkpoint > 0.0:
		hud.update_debug_label(level.position.y)


func start_screen_shake(amount: float = 1.0) -> void:
	shake_amount = amount


func stop_screen_shake() -> void:
	shake_amount = 0.0
	camera.offset = camera_base_offset


func player_did_die() -> void:
	level.intro_audio_stream.stop()
	level.loop_audio_stream.stop()
	boss_stream.stop()
	death_stream.play()
	
	await get_tree().create_timer(3.5).timeout
	
	if not is_instance_valid(self):
		return
	
	GameState.update_lives(-1)
	GameState.powerup_count = 0
	GameState.reset_player_speed()
	
	if GameState.lives >= 0:
		var main := get_parent() as Main
		
		if is_instance_valid(main):
			main.restart_game(self)
	else:
		_play_game_over()


func _play_game_over() -> void:
	level.stop_scrolling()
	
	game_over_hud.show()
	hud.hide()
	enemies.hide()
	extras.hide()
	
	game_over_score_label.text = GameState.get_score_str()
	game_over_stream.play()
	
	await get_tree().create_timer(6.0).timeout
	
	if is_instance_valid(self):
		_return_to_title()


func _return_to_title() -> void:
	var main_scene = get_parent() as Main
	
	if main_scene == null:
		return
	
	GameState.reset_all()
	
	queue_free()
	
	var title_scene = TITLE_SCENE.instantiate()
	main_scene.add_child(title_scene)
	main_scene.title_scene = title_scene
	main_scene.current_scene = Main.Scene.TITLE


func approach_boss() -> void:
	boss_warning_hud.show()
	
	_fade_out_music(level.intro_audio_stream, 16.0)
	_fade_out_music(level.loop_audio_stream, 16.0)
	
	await get_tree().create_timer(3.0).timeout
	if is_instance_valid(self):
		boss_warning_hud.hide()
	
	await get_tree().create_timer(4.0).timeout
	if is_instance_valid(self):
		boss_stream.play()


func did_defeat_boss() -> void:
	boss_stream.stop()
	player.escape()
	
	await get_tree().create_timer(3.0).timeout
	
	if is_instance_valid(self) and is_instance_valid(hud):
		await hud.fade_to_white(2.0)
		
		if is_instance_valid(self):
			var next_scene: PackedScene
			
			match GameState.current_level:
				1:
					next_scene = LEVEL2_SCENE
				2:
					next_scene = LEVEL3_SCENE
				3:
					next_scene = LEVEL1_SCENE
				_:
					push_error("GS: Invalid level! ", GameState.current_level)
					next_scene = LEVEL1_SCENE
			
			next_level(next_scene)


func next_level(scene: PackedScene) -> void:
	if is_instance_valid(self):
		remove_child(level)
		level.queue_free()
	
	# Cleanup for Next Level
	stop_screen_shake()
	hud.hide()
	hud.remove_fade(0.0)
	GameState.reset_checkpoints()
	
	# Setup for Next Level
	setup_player()
	setup_level(scene)


func _fade_out_music(stream_player: AudioStreamPlayer, duration: float) -> void:
	var tween := create_tween()
	tween.tween_property(stream_player, "volume_db", -80.0, duration)
	
	await tween.finished
	
	if is_instance_valid(stream_player):
		stream_player.stop()


func collect_powerup(type: Powerup.Type) -> void:
	match type:
		Powerup.Type.MAIN, Powerup.Type.TRIPLE, Powerup.Type.LASER:
			hud.change_icon(type)
		Powerup.Type.DRONE:
			if not drone1.is_unlocked:
				drone1.unlock(Player.TRAIL_LENGTH)
				powerup_manager.drone_count += 1
			elif not drone2.is_unlocked:
				drone2.unlock(Player.TRAIL_LENGTH * 2)
				powerup_manager.drone_count += 1


func _on_blink_timer_timeout() -> void:
	blink_timer.start()
	warning_label.visible = !warning_label.visible
