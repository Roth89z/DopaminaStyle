extends Area2D
"""Portal that requests an arena when the player touches it."""

@export var difficulty: int = 1
var world: Node = null

func set_world(world_ref: Node) -> void:
    world = world_ref

func _ready() -> void:
    connect("body_entered", Callable(self, "_on_body_entered"))

func _on_body_entered(body: Node) -> void:
    if body.name != "Player":
        return
    if world:
        var config := {
            "difficulty": difficulty
        }
        world.request_arena_run(config)
    queue_free()
