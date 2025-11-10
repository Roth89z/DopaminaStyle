extends Node2D
"""Controls the tap-based arena gameplay."""

signal arena_finished(result: Dictionary)

@export var soldier_scene: PackedScene
@export var block_scene: PackedScene
@export var soldier_spawn_position: Vector2 = Vector2(80, 600)
@export var lane_y: float = 520.0
@export var time_limit: float = 25.0

var is_running: bool = false
var elapsed: float = 0.0

func _ready() -> void:
    set_process(false)
    set_process_unhandled_input(false)

func start_arena(config: Dictionary) -> void:
    _clear_arena()
    is_running = true
    elapsed = 0.0
    set_process(true)
    set_process_unhandled_input(true)
    var difficulty: int = config.get("difficulty", 1)
    _spawn_blocks(difficulty)

func _process(delta: float) -> void:
    if not is_running:
        return
    elapsed += delta
    if elapsed >= time_limit:
        _finish_arena(false)

func _unhandled_input(event: InputEvent) -> void:
    if not is_running:
        return
    if event is InputEventScreenTouch and event.pressed:
        _spawn_soldier()
    elif event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
        _spawn_soldier()

func _spawn_soldier() -> void:
    if not soldier_scene:
        return
    var soldier := soldier_scene.instantiate()
    soldier.position = soldier_spawn_position
    add_child(soldier)

func _spawn_blocks(difficulty: int) -> void:
    if not block_scene:
        return
    var count := 5 + difficulty * 2
    for i in range(count):
        var block := block_scene.instantiate()
        block.position = Vector2(360 + i * 120, lane_y)
        block.hp = 6 + difficulty * 4
        add_child(block)

func _check_end_condition() -> void:
    if not is_running:
        return
    for child in get_children():
        if child.has_method("is_block") and child.is_block():
            return
    _finish_arena(true)

func _finish_arena(success: bool) -> void:
    if not is_running:
        return
    is_running = false
    set_process(false)
    set_process_unhandled_input(false)
    var result := {
        "gold": success ? 25 : 10,
        "heal": success ? 12 : 0,
        "atk_bonus": success ? 1 : 0
    }
    emit_signal("arena_finished", result)
    call_deferred("_clear_arena")

func _clear_arena() -> void:
    for child in get_children():
        if child.has_method("queue_free"):
            child.queue_free()
    set_process(false)
    set_process_unhandled_input(false)
