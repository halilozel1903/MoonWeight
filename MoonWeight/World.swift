import Foundation

/// A place in the solar system and how strongly it pulls, compared with the Earth.
enum World: String, CaseIterable, Identifiable {
    case moon = "Moon"
    case mercury = "Mercury"
    case venus = "Venus"
    case mars = "Mars"
    case jupiter = "Jupiter"
    case saturn = "Saturn"
    case uranus = "Uranus"
    case neptune = "Neptune"

    var id: Self { self }

    /// Surface gravity, from the planetary fact sheet of NASA.
    var gravity: Double {
        switch self {
        case .moon: 0.166
        case .mercury: 0.378
        case .venus: 0.907
        case .mars: 0.377
        case .jupiter: 2.36
        case .saturn: 0.916
        case .uranus: 0.889
        case .neptune: 1.12
        }
    }

    /// What a scale would show there for something that weighs `weight` on the Earth.
    func weight(for weight: Double) -> Double {
        weight * gravity
    }
}

/// Reads a weight the way the user writes it, with a comma or a point. Returns nil for text and for zero or less.
func parseWeight(_ text: String) -> Double? {
    let number = text.trimmingCharacters(in: .whitespaces).replacingOccurrences(of: ",", with: ".")
    guard let weight = Double(number), weight > 0, weight.isFinite else { return nil }
    return weight
}
