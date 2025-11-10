extends Node2D
"""
GameManager coordinates transitions between the autorun world and the arena.
"""

@onready var autorun_world: Node = $AutorunWorld
@onready var line_arena: Node = $LineArena

var current_mode: String = "autorun"

func _ready() -> void:
    set_mode_autorun()
    autorun_world.connect("request_arena", Callable(self, "_on_request_arena"))
    line_arena.connect("arena_finished", Callable(self, "_on_arena_finished"))

func set_mode_autorun() -> void:
    current_mode = "autorun"
    autorun_world.visible = true
    line_arena.visible = false
    autorun_world.process_mode = Node.PROCESS_MODE_INHERIT
    line_arena.process_mode = Node.PROCESS_MODE_DISABLED

func set_mode_arena(config: Dictionary) -> void:
    current_mode = "arena"
    autorun_world.visible = false
    autorun_world.process_mode = Node.PROCESS_MODE_DISABLED
    line_arena.visible = true
    line_arena.process_mode = Node.PROCESS_MODE_INHERIT
    line_arena.start_arena(config)

func _on_request_arena(config: Dictionary) -> void:
    set_mode_arena(config)

func _on_arena_finished(result: Dictionary) -> void:
    var player: Node = autorun_world.get_node("Player")
    if result.has("heal"):
        player.hp = min(player.max_hp, player.hp + int(result["heal"]))
    if result.has("atk_bonus"):
        player.atk += int(result["atk_bonus"])
    if result.has("gold"):
        player.gold += int(result["gold"])
    set_mode_autorun()
