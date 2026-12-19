extends SceneTree

const GardenState = preload("res://scripts/garden_state.gd")
var failures: int = 0
var checks: int = 0

func check(condition: bool, message: String) -> void:
    checks += 1
    if not condition:
        failures += 1
        printerr("FAIL: " + message)

func _initialize() -> void:
    var state = GardenState.new()
    check(state.energy == 0 and state.best == 0, "initial state")
    state.tap()
    check(state.energy == 1 and state.best == 1, "tap adds light")
    for i in range(4):
        state.tap()
    check(state.stage() == 1, "five taps advances stage")
    state.restore(20, 10)
    check(state.stage() == 4 and state.best == 20, "restore preserves valid best")
    state.reset()
    check(state.energy == 0 and state.best == 20, "reset keeps best")
    state.restore(-8, -2)
    check(state.energy == 0 and state.best == 0, "invalid negative values clamped")
    state.restore(999999, 999999)
    state.tap()
    check(state.energy == 999999, "maximum value capped")
    var config := ConfigFile.new()
    config.set_value("garden", "energy", 12)
    check(config.save("user://test_garden.cfg") == OK, "save succeeds")
    var restored := ConfigFile.new()
    check(restored.load("user://test_garden.cfg") == OK
        and restored.get_value("garden", "energy") == 12, "saved progress restores")
    print("Garden tests: %d checks, %d failures" % [checks, failures])
    quit(0 if failures == 0 else 1)
