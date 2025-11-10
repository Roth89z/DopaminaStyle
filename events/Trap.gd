extends Area2D
"""Trap event that immediately damages the player."""

@export var damage: int = 8
var world: Node = null

func set_world(world_ref: Node) -> void:
    world = world_ref

func _ready() -> void:
    connect("body_entered", Callable(self, "_on_body_entered"))

func _on_body_entered(body: Node) -> void:
    if body.name != "Player":
        return
    if world:
        world.apply_damage_to_player(damage)
    queue_free()
