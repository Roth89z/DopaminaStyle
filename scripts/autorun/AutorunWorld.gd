extends Node2D
"""
Autorun world container that forwards events to the player and UI.
"""

signal request_arena(config: Dictionary)

@onready var player: CharacterBody2D = $Player
@onready var event_spawner: Node2D = $EventSpawner
@onready var ui: Control = $UIAutorun

func _ready() -> void:
    if event_spawner.has_method("set_world"):
        event_spawner.set_world(self)
    if ui.has_method("set_player"):
        ui.set_player(player)

func apply_damage_to_player(amount: int) -> void:
    player.hp = max(player.hp - amount, 0)

func heal_player(amount: int) -> void:
    player.hp = min(player.max_hp, player.hp + amount)

func grant_gold(amount: int) -> void:
    player.gold += amount

func grant_stat(atk_delta: int = 0, def_delta: int = 0) -> void:
    player.atk += atk_delta
    player.def += def_delta

func request_arena_run(config: Dictionary) -> void:
    emit_signal("request_arena", config)
