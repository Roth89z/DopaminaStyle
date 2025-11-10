extends Node2D
"""Container for the arena mode that forwards events from the controller."""

signal arena_finished(result: Dictionary)

@onready var controller: Node = $ArenaController
@onready var ui: Control = $UIArena

func _ready() -> void:
    controller.connect("arena_finished", Callable(self, "_on_controller_finished"))
    if ui.has_method("set_controller"):
        ui.set_controller(controller)

func start_arena(config: Dictionary) -> void:
    controller.start_arena(config)

func _on_controller_finished(result: Dictionary) -> void:
    emit_signal("arena_finished", result)
