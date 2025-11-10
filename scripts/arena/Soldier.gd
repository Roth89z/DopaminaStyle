extends Area2D
"""Projectile-like soldier that advances forward and damages blocks."""

@export var speed: float = 360.0
@export var damage: int = 3

func _ready() -> void:
    connect("area_entered", Callable(self, "_on_area_entered"))

func _process(delta: float) -> void:
    position.x += speed * delta
    if position.x > 2200.0:
        queue_free()

func _on_area_entered(area: Area2D) -> void:
    if area.has_method("apply_damage"):
        area.call("apply_damage", damage)
        queue_free()
