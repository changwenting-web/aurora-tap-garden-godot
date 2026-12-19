extends Control

const GardenState = preload("res://scripts/garden_state.gd")
var state = GardenState.new()
var energy_label: Label
var best_label: Label
var stage_label: Label
var tap_button: Button
var pulse: float = 0.0
var save_file := ConfigFile.new()

func _ready() -> void:
    if save_file.load("user://garden.cfg") == OK:
        state.restore(int(save_file.get_value("garden", "energy", 0)),
            int(save_file.get_value("garden", "best", 0)))
    var margin := MarginContainer.new()
    margin.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
    margin.add_theme_constant_override("margin_left", 48)
    margin.add_theme_constant_override("margin_right", 48)
    margin.add_theme_constant_override("margin_top", 70)
    margin.add_theme_constant_override("margin_bottom", 60)
    add_child(margin)
    var column := VBoxContainer.new()
    column.add_theme_constant_override("separation", 20)
    margin.add_child(column)
    _add_label(column, "AURORA TAP GARDEN", 30)
    _add_label(column, "GODOT 4  /  VERSION 1.0.1", 17)
    _add_label(column, "Tap the light. Grow your garden.", 23)
    energy_label = _add_label(column, "", 32)
    best_label = _add_label(column, "", 21)
    var spacer := Control.new()
    spacer.custom_minimum_size = Vector2(0, 280)
    column.add_child(spacer)
    stage_label = _add_label(column, "", 26)
    tap_button = Button.new()
    tap_button.text = "COLLECT LIGHT"
    tap_button.custom_minimum_size = Vector2(0, 90)
    tap_button.add_theme_font_size_override("font_size", 28)
    tap_button.pressed.connect(_on_tap)
    column.add_child(tap_button)
    var reset_button := Button.new()
    reset_button.text = "START A NEW GARDEN"
    reset_button.custom_minimum_size = Vector2(0, 72)
    reset_button.add_theme_font_size_override("font_size", 22)
    reset_button.pressed.connect(_on_reset)
    column.add_child(reset_button)
    _add_label(column, "Progress saves locally. No account needed.", 19)
    _refresh()

func _add_label(column: VBoxContainer, text: String, font_size: int) -> Label:
    var label := Label.new()
    label.text = text
    label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
    label.add_theme_font_size_override("font_size", font_size)
    label.add_theme_color_override("font_color", Color(0.78, 0.95, 1.0))
    column.add_child(label)
    return label

func _on_tap() -> void:
    state.tap()
    pulse = 1.0
    _save()
    _refresh()

func _on_reset() -> void:
    state.reset()
    _save()
    _refresh()

func _save() -> void:
    save_file.set_value("garden", "energy", state.energy)
    save_file.set_value("garden", "best", state.best)
    var result := save_file.save("user://garden.cfg")
    if result != OK:
        push_warning("Could not save garden progress: %s" % result)

func _refresh() -> void:
    energy_label.text = "LIGHT COLLECTED  %d" % state.energy
    best_label.text = "BEST GARDEN  %d" % state.best
    var stages := ["Seed", "Sprout", "Bud", "Bloom", "Aurora"]
    stage_label.text = "GARDEN STAGE: " + stages[state.stage()]
    queue_redraw()

func _process(delta: float) -> void:
    pulse = maxf(0.0, pulse - delta * 2.0)
    queue_redraw()

func _draw() -> void:
    var center := Vector2(size.x * 0.5, 525.0)
    var radius := 48.0 + float(state.stage()) * 12.0 + pulse * 10.0
    for i in range(3):
        draw_circle(center, radius + 25.0 + float(i) * 22.0,
            Color(0.18, 0.85, 0.8, 0.035 + 0.01 * float(2 - i)))
    var petals := 5 + state.stage() * 2
    for i in range(petals):
        var angle := TAU * float(i) / float(petals)
        var petal_center := center + Vector2(cos(angle), sin(angle)) * radius * 0.85
        draw_circle(petal_center, 24.0 + float(state.stage()) * 3.0,
            Color(0.25, 0.85, 0.75, 0.7))
    draw_circle(center, radius * 0.62, Color(0.7, 0.6, 1.0))
    draw_circle(center, radius * 0.25, Color(0.95, 1.0, 0.88))
