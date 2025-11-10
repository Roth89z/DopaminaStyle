extends CharacterBody2D
"""Simple autorun player that constantly walks to the right."""

@export var speed: float = 120.0
var max_hp: int = 50
var hp: int = 50
var atk: int = 5
var def: int = 1
var gold: int = 0

func _physics_process(delta: float) -> void:
    velocity = Vector2(speed, 0.0)
    move_and_slide()
