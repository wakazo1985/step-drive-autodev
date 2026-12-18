extends SceneTree

const LoaderScene = preload("res://runtime_save_load.tscn")
var results: Array = []

func _initialize() -> void:
	call_deferred("run")

func record(name: String, passed: bool, value: Variant) -> void:
	results.append({"case":name, "pass":passed, "observed":value})
	print("CASE ", JSON.stringify(results[-1]))

func run() -> void:
	var demo = LoaderScene.instantiate()
	root.add_child(demo)
	for ext in ["wav", "mp3", "ogg"]:
		demo.open_file(ProjectSettings.globalize_path("res://fixtures/input." + ext))
		var stream: AudioStream = demo.audio_stream_player.stream
		var length = stream.get_length() if stream else -1
		record("upstream_loader_" + ext, stream != null and abs(length - 2.0) < 0.15, length)
	var bad = AudioStreamWAV.load_from_file(ProjectSettings.globalize_path("res://fixtures/broken.wav"))
	record("broken_wav_api_reject", bad == null, bad == null)
	var opus = AudioStreamOggVorbis.load_from_file(ProjectSettings.globalize_path("res://fixtures/unsupported.ogg"))
	record("opus_api_reject", opus == null, opus == null)
	demo.open_file(ProjectSettings.globalize_path("res://fixtures/broken.wav"))
	# The upstream demo should show a user-visible error instead of dereferencing null.
	record("upstream_loader_broken_error_visible", demo.error_label.visible, demo.error_label.visible)
	var p = AudioStreamPlayer.new()
	root.add_child(p)
	p.stream = AudioStreamWAV.load_from_file(ProjectSettings.globalize_path("res://fixtures/input.wav"))
	var c = Conductor.new()
	c.player = p
	c.bpm = 120
	root.add_child(c)
	record("upstream_beat_duration", abs(c.get_beat_duration() - 0.5) < 0.00001, c.get_beat_duration())
	c.play()
	await create_timer(0.35).timeout
	var pos = p.get_playback_position()
	var beat = c.get_current_beat()
	record("upstream_conductor_running", pos > 0.15 and beat > 0.1, {"playback_sec":pos,"beat":beat,"raw_beat":c.get_current_beat_raw()})
	c.is_paused = true
	await create_timer(0.12).timeout
	var paused_pos = p.get_playback_position()
	var paused_beat = c.get_current_beat()
	await create_timer(0.30).timeout
	var dpos = p.get_playback_position() - paused_pos
	var dbeat = c.get_current_beat() - paused_beat
	record("audio_pause_position_stable", abs(dpos) < 0.04, dpos)
	record("conductor_pause_phase_stable", abs(dbeat) < 0.04, dbeat)
	c.is_paused = false
	await create_timer(0.30).timeout
	record("audio_resume", p.get_playback_position() > paused_pos + 0.1, p.get_playback_position())
	c.stop()
	record("audio_stop", not p.playing, p.playing)
	c.play()
	await create_timer(0.15).timeout
	record("audio_restart_from_beginning", p.get_playback_position() < 0.4 and p.get_playback_position() > 0.02, p.get_playback_position())
	c.stop()
	print("RESULT_JSON ",JSON.stringify(results))
	quit(1 if results.any(func(x):return not x.pass) else 0)
