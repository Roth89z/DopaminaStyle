extends Area2D
"""Simple destructible block for the arena."""

var hp: int = 10

func is_block() -> bool:
    return true

func apply_damage(amount: int) -> void:
    hp -= amount
    if hp <= 0:
        queue_free()
        get_parent().call_deferred("_check_end_condition")
