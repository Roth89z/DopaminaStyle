extends Node2D
"""Spawns random autorun events ahead of the player as they advance."""

@export var spawn_distance: float = 400.0
@export var player_path: NodePath

var last_spawn_x: float = 0.0
var player: Node = null
var world: Node = null

var event_scenes := {
    "chest": preload("res://events/Chest.tscn"),
    "enemy": preload("res://events/Enemy.tscn"),
    "trap": preload("res://events/Trap.tscn"),
    "arena_portal": preload("res://events/ArenaPortal.tscn")
}

func _ready() -> void:
    if player_path != NodePath():
        player = get_node(player_path)
    if player:
        last_spawn_x = player.position.x + spawn_distance
    randomize()

func set_world(world_ref: Node) -> void:
    world = world_ref
    if not player and player_path != NodePath():
        player = get_node(player_path)

func _process(delta: float) -> void:
    if not player:
        return
    if player.position.x > last_spawn_x:
        _spawn_random_event(player.position.x + spawn_distance)
        last_spawn_x += spawn_distance

func _spawn_random_event(x_pos: float) -> void:
    var keys := event_scenes.keys()
    if keys.is_empty():
        return
    var key := keys[randi() % keys.size()]
    var scene: Node2D = event_scenes[key].instantiate()
    scene.position = Vector2(x_pos, player.position.y)
    add_child(scene)
    if scene.has_method("set_world") and world:
        scene.set_world(world)
