extends Node2D
@onready var player = $Char/CharacterBody2D
@onready var camera = $Camera2D

var default_zoom = Vector2(4, 4)
var zoomed_in = Vector2(8, 8)
var cast_duration = 2.0
var is_casting = false

func _ready() -> void:
	camera.zoom = default_zoom
	player.zoom_requested.connect(_on_zoom_requested)

func _on_zoom_requested():
	if is_casting:
		return
	is_casting = true
	player.is_casting = true
	
	Engine.time_scale = 0.3
	
	var elapsed = 0.0
	var zoom_speed = 5.0
	
	while elapsed < cast_duration:
		var real_delta = get_process_delta_time() / Engine.time_scale
		elapsed += real_delta
		camera.global_position = camera.global_position.lerp(player.global_position, real_delta * 6.0)
		camera.zoom = camera.zoom.lerp(zoomed_in, real_delta * zoom_speed)
		await get_tree().process_frame
	
	Engine.time_scale = 1.0
	camera.zoom = default_zoom
	player.is_casting = false
	is_casting = false

func _process(delta: float) -> void:
	if not is_casting:
		pass
