extends Area2D
"""Enemy event that resolves a quick stat-based combat."""

@export var attack: int = 6
@export var defense: int = 2
@export var hp: int = 20

var world: Node = null

func set_world(world_ref: Node) -> void:
    world = world_ref

func _ready() -> void:
    connect("body_entered", Callable(self, "_on_body_entered"))

func _on_body_entered(body: Node) -> void:
    if body.name != "Player":
        return
    var player_atk: int = body.atk
    var player_def: int = body.def
    var player_damage := max(player_atk - defense, 1)
    var enemy_damage := max(attack - player_def, 1)
    hp -= player_damage
    if world:
        world.apply_damage_to_player(enemy_damage)
        if hp <= 0:
            world.grant_gold(15)
    queue_free()
