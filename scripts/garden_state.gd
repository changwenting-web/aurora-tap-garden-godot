extends RefCounted

var energy: int = 0
var best: int = 0

func restore(saved_energy: int, saved_best: int) -> void:
    energy = clampi(saved_energy, 0, 999999)
    best = clampi(maxi(saved_best, energy), 0, 999999)

func tap() -> void:
    energy = mini(energy + 1, 999999)
    best = maxi(best, energy)

func reset() -> void:
    energy = 0

func stage() -> int:
    return mini(energy / 5, 4)
