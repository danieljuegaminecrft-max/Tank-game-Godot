# Sistema de audio con música procedural y efectos
extends Node

var music_player: AudioStreamPlayer = null
var sfx_players: Dictionary = {}
var audio_generator: AudioStreamGenerator = null
var playback: AudioStreamPlayback = null

func _ready() -> void:
	_setup_audio()

func _setup_audio() -> void:
	# Crear reproductor de música
	music_player = AudioStreamPlayer.new()
	add_child(music_player)
	
	# Crear generador de audio para música procedural
	audio_generator = AudioStreamGenerator.new()
	audio_generator.mix_rate = 44100
	music_player.stream = audio_generator
	
	if music_player.stream:
		playback = music_player.get_stream_playback()

	func _process(delta: float) -> void:
	if Global.music_enabled and playback:
		_generate_music(delta)

func _generate_music(delta: float) -> void:
	var frames_to_fill = audio_generator.get_frames_available()
	if frames_to_fill == 0:
		return
	
	var frame = AudioFrame.new()
	var sample_rate = audio_generator.mix_rate
	var time = Engine.get_physics_frames() / float(sample_rate)
	
	for i in range(frames_to_fill):
		# Generar tono simple (La 440Hz)
		var frequency = 440.0
		var value = sin(TAU * frequency * (time + i / float(sample_rate))) * 0.3
		
		# Añadir variación con delay
		var value2 = sin(TAU * (frequency * 1.5) * (time + i / float(sample_rate))) * 0.1
		value += value2
		
		frame.left = value
		frame.right = value
		playback.push_frame(frame)

func play_sfx(sfx_name: String, pitch: float = 1.0) -> void:
	if not Global.sfx_enabled:
		return
	
	if sfx_name not in sfx_players:
		var player = AudioStreamPlayer.new()
		add_child(player)
		sfx_players[sfx_name] = player
	
	var player = sfx_players[sfx_name]
	player.pitch_scale = pitch
	
	match sfx_name:
		"shoot":
			_generate_shoot_sound(player)
		"explosion":
			_generate_explosion_sound(player)
		"hit":
			_generate_hit_sound(player)

func _generate_shoot_sound(player: AudioStreamPlayer) -> void:
	var generator = AudioStreamGenerator.new()
	generator.mix_rate = 44100
	player.stream = generator
	
	var frames = 5000  # 0.11 segundos
	var playback = player.get_stream_playback()
	
	for i in range(frames):
		var freq = 800.0 - (i / float(frames)) * 400.0
		var t = i / 44100.0
		var value = sin(TAU * freq * t)
		var envelope = 1.0 - (i / float(frames))
		
		var frame = AudioFrame.new()
		frame.left = value * envelope * 0.3
		frame.right = value * envelope * 0.3
		playback.push_frame(frame)
	
	player.play()

func _generate_explosion_sound(player: AudioStreamPlayer) -> void:
	var generator = AudioStreamGenerator.new()
	generator.mix_rate = 44100
	player.stream = generator
	
	var frames = 22050  # 0.5 segundos
	var playback = player.get_stream_playback()
	
	for i in range(frames):
		var freq = 150.0 + randf_range(-50, 50)
		var t = i / 44100.0
		var value = randf_range(-1, 1)
		var envelope = 1.0 - (i / float(frames))
		
		var frame = AudioFrame.new()
		frame.left = value * envelope * 0.4
		frame.right = value * envelope * 0.4
		playback.push_frame(frame)
	
	player.play()

func _generate_hit_sound(player: AudioStreamPlayer) -> void:
	var generator = AudioStreamGenerator.new()
	generator.mix_rate = 44100
	player.stream = generator
	
	var frames = 4410  # 0.1 segundos
	var playback = player.get_stream_playback()
	
	for i in range(frames):
		var freq = 600.0
		var t = i / 44100.0
		var value = sin(TAU * freq * t)
		var envelope = 1.0 - (i / float(frames))
		
		var frame = AudioFrame.new()
		frame.left = value * envelope * 0.3
		frame.right = value * envelope * 0.3
		playback.push_frame(frame)
	
	player.play()

func toggle_music() -> void:
	Global.music_enabled = !Global.music_enabled
	if music_player:
		music_player.stream_paused = !Global.music_enabled

func toggle_sfx() -> void:
	Global.sfx_enabled = !Global.sfx_enabled
