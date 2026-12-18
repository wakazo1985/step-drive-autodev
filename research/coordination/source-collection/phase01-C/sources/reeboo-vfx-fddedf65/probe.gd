extends SceneTree
var passed := 0
var checked := 0
var finished_count := 0
func check_case(label: String, result: bool) -> void:
	checked += 1
	passed += int(result)
	print("CASE ", label, " ", "PASS" if result else "FAIL")
func _initialize() -> void:
	run.call_deferred()
func run() -> void:
	var scene := load("res://addons/reeboo_vfx/effects/hit_spark.tscn") as PackedScene
	check_case("packed_scene_load", scene != null)
	if scene == null:
		quit(1)
		return
	var fx = scene.instantiate()
	fx.autoplay = false
	fx.auto_free = false
	root.add_child(fx)
	check_case("five_particle_layers", fx.find_children("*", "GPUParticles3D", true, false).size() == 5)
	check_case("one_light", fx.find_children("*", "Light3D", true, false).size() == 1)
	check_case("one_shot", not fx.is_looping())
	check_case("duration_default", is_equal_approx(fx.get_duration(), 0.8))
	fx.time_scale = 2.0
	check_case("duration_at_2x", is_equal_approx(fx.get_duration(), 0.4))
	fx.finished.connect(func(): finished_count += 1)
	fx.play()
	await create_timer(0.15).timeout
	fx.play()
	await create_timer(0.3).timeout
	check_case("replay_cancels_first_finish", finished_count == 0)
	await create_timer(0.2).timeout
	check_case("second_play_finishes_once", finished_count == 1)
	fx.queue_free()
	var auto = scene.instantiate()
	auto.time_scale = 2.0
	root.add_child(auto)
	await create_timer(0.65).timeout
	check_case("autoplay_autofree", not is_instance_valid(auto))
	var stopped = scene.instantiate()
	stopped.autoplay = false
	stopped.time_scale = 2.0
	root.add_child(stopped)
	stopped.play()
	stopped.stop()
	await create_timer(0.65).timeout
	check_case("stop_autofree", not is_instance_valid(stopped))
	print("RESULT ", passed, "/", checked)
	quit(0 if passed == checked else 1)
