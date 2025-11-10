extends Area2D
"""Chest event that grants gold and a small heal."""

@export var gold_reward: int = 10
@export var heal_amount: int = 5

var world: Node = null

func set_world(world_ref: Node) -> void:
    world = world_ref

func _ready() -> void:
    connect("body_entered", Callable(self, "_on_body_entered"))

func _on_body_entered(body: Node) -> void:
    if body.name != "Player":
        return
    if world:
        world.grant_gold(gold_reward)
        world.heal_player(heal_amount)
    queue_free()
