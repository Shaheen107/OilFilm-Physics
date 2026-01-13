import Foundation
import SwiftUI
import Combine

// ======================================================
// MARK: - 1️⃣ Oil Entry (Main Oil Journal)
// ======================================================
struct OilEntry: Identifiable, Codable {
    var id = UUID()
    
    var oilName: String                    // e.g., "Argan Glow"
    var oilType: String                    // Hair, Skin, Massage, Essential
    var baseOil: String                    // Coconut, Jojoba, Olive, etc.
    var viscosityFeel: String              // Light, Medium, Thick
    var thicknessMicron: Double            // Film thickness estimate
    var spreadRadiusCM: Double             // How far it spreads
    var absorptionTimeMin: Double          // Minutes to absorb
    var scentProfile: String               // Citrus, Floral, Woody
    var scentEvolution: String             // "Fresh → Sweet → Warm"
    var temperatureEffect: String          // "Becomes thinner at heat"
    var appliedAmountML: Double            // ML applied
    var appliedOnArea: String              // Face, Hair, Body
    var applicationTime: String            // "YYYY-MM-DD"
    var comfortRating: Double              // 0-10
    var notes: String
}

// ======================================================
// MARK: - 2️⃣ Spread Test Entry (Film Spread Physics)
// ======================================================
struct SpreadTestEntry: Identifiable, Codable {
    var id = UUID()
    
    var testName: String                   // e.g., "Palm Spread Test"
    var oilUsed: String
    var surfaceType: String                // Skin, Paper, Glass, Fabric
    var initialDropSizeML: Double
    var spreadRadiusAfter1MinCM: Double
    var spreadRadiusAfter5MinCM: Double
    var spreadRadiusAfter10MinCM: Double
    var spreadPatternType: String          // Uniform, Ring, Patchy
    var spreadSpeedScore: Double           // 0-100
    var thicknessStabilityScore: Double    // 0-100
    var temperatureCelsius: Double
    var humidityPercent: Double
    var observedSlipLevel: Double          // 0-10
    var residueLevel: Double               // 0-10
    var testedBy: String
    var notes: String
}

// ======================================================
// MARK: - 3️⃣ Absorption & Residue Entry
// ======================================================
struct AbsorptionResidueEntry: Identifiable, Codable {
    var id = UUID()
    
    var oilName: String
    var absorptionTestType: String         // Skin test, Paper test
    var appliedAmountML: Double
    var absorptionTimeMin: Double
    var residueClarityScore: Double        // 0-100 (how clean the finish is)
    var greasyFeelScore: Double            // 0-10
    var drynessAfterAbsorptionScore: Double// 0-10
    var stickinessScore: Double            // 0-10
    var shineLevelScore: Double            // 0-10
    var afterFeelDescription: String       // Smooth, Dry, Sticky, Heavy
    var skinReaction: String               // None, Redness, Itch
    var afterHoursObservation: String      // "After 3 hrs: smooth"
    var reapplicationNeedScore: Double     // 0-10
    var season: String                     // Summer, Winter
    var testedBy: String
    var notes: String
}

// ======================================================
// MARK: - 4️⃣ Scent Evolution Entry (Time-based fragrance behavior)
// ======================================================
struct ScentEvolutionEntry: Identifiable, Codable {
    var id = UUID()
    
    var oilName: String
    var scentStartProfile: String          // First impression
    var scentAfter10Min: String
    var scentAfter30Min: String
    var scentAfter1Hour: String
    var scentAfter3Hours: String
    var intensityStart: Double             // 0-10
    var intensityPeak: Double              // 0-10
    var peakTimeMin: Double
    var dryDownScent: String               // Final scent
    var longevityHours: Double
    var projectionDistanceCM: Double       // how far scent travels
    var scentStabilityScore: Double        // 0-100
    var temperatureEffectOnScent: String   // "Stronger in heat"
    var moodImpact: String                 // Relaxing, Fresh, Energizing
    var ratedBy: String
    var notes: String
}


// ======================================================
// MARK: - 1️⃣ Oil Manager
// ======================================================
class OilManager: ObservableObject {
    @Published var entries: [OilEntry] = [] {
        didSet { saveData() }
    }
    private let storageKey = "OilEntries"

    init() {
        loadData()
        if entries.isEmpty {
            entries = [
                OilEntry(
                    oilName: "Argan Glow",
                    oilType: "Skin",
                    baseOil: "Argan",
                    viscosityFeel: "Medium",
                    thicknessMicron: 18.0,
                    spreadRadiusCM: 9.5,
                    absorptionTimeMin: 12.0,
                    scentProfile: "Warm Nutty",
                    scentEvolution: "Nutty → Soft Sweet → Clean",
                    temperatureEffect: "Becomes thinner and spreads faster in heat",
                    appliedAmountML: 1.8,
                    appliedOnArea: "Face",
                    applicationTime: "2025-02-10",
                    comfortRating: 8.7,
                    notes: "Feels premium, absorbs cleanly after 10–12 minutes."
                ),
                OilEntry(
                    oilName: "Coconut Shield",
                    oilType: "Hair",
                    baseOil: "Coconut",
                    viscosityFeel: "Thick",
                    thicknessMicron: 28.0,
                    spreadRadiusCM: 6.2,
                    absorptionTimeMin: 25.0,
                    scentProfile: "Sweet Tropical",
                    scentEvolution: "Strong Coconut → Soft Vanilla → Mild",
                    temperatureEffect: "Solidifies in cold, melts quickly in warmth",
                    appliedAmountML: 3.0,
                    appliedOnArea: "Hair",
                    applicationTime: "2025-03-02",
                    comfortRating: 7.4,
                    notes: "Leaves shine but greasy if over-applied."
                )
            ]
            saveData()
        }
    }

    func addItem(_ item: OilEntry) { entries.append(item) }
    func updateItem(_ item: OilEntry) {
        if let i = entries.firstIndex(where: { $0.id == item.id }) { entries[i] = item }
    }
    func deleteItem(at offsets: IndexSet) { entries.remove(atOffsets: offsets) }

    private func loadData() {
        guard let data = UserDefaults.standard.data(forKey: storageKey),
              let decoded = try? JSONDecoder().decode([OilEntry].self, from: data) else { return }
        entries = decoded
    }

    private func saveData() {
        guard let encoded = try? JSONEncoder().encode(entries) else { return }
        UserDefaults.standard.set(encoded, forKey: storageKey)
    }
}

// ======================================================
// MARK: - 2️⃣ Spread Test Manager
// ======================================================
class SpreadTestManager: ObservableObject {
    @Published var entries: [SpreadTestEntry] = [] {
        didSet { saveData() }
    }
    private let storageKey = "SpreadTestEntries"

    init() {
        loadData()
        if entries.isEmpty {
            entries = [
                SpreadTestEntry(
                    testName: "Palm Spread Test",
                    oilUsed: "Argan Glow",
                    surfaceType: "Skin",
                    initialDropSizeML: 0.6,
                    spreadRadiusAfter1MinCM: 3.5,
                    spreadRadiusAfter5MinCM: 6.5,
                    spreadRadiusAfter10MinCM: 8.2,
                    spreadPatternType: "Uniform",
                    spreadSpeedScore: 78,
                    thicknessStabilityScore: 82,
                    temperatureCelsius: 29,
                    humidityPercent: 60,
                    observedSlipLevel: 7.8,
                    residueLevel: 3.2,
                    testedBy: "S. Rahim",
                    notes: "Smooth uniform spread, low residue."
                ),
                SpreadTestEntry(
                    testName: "Glass Slide Spread",
                    oilUsed: "Coconut Shield",
                    surfaceType: "Glass",
                    initialDropSizeML: 0.8,
                    spreadRadiusAfter1MinCM: 2.0,
                    spreadRadiusAfter5MinCM: 3.2,
                    spreadRadiusAfter10MinCM: 4.5,
                    spreadPatternType: "Patchy",
                    spreadSpeedScore: 52,
                    thicknessStabilityScore: 88,
                    temperatureCelsius: 24,
                    humidityPercent: 48,
                    observedSlipLevel: 9.0,
                    residueLevel: 6.5,
                    testedBy: "T. Khan",
                    notes: "Slow spread, stays thick, heavy residue."
                )
            ]
            saveData()
        }
    }

    func addItem(_ item: SpreadTestEntry) { entries.append(item) }
    func updateItem(_ item: SpreadTestEntry) {
        if let i = entries.firstIndex(where: { $0.id == item.id }) { entries[i] = item }
    }
    func deleteItem(at offsets: IndexSet) { entries.remove(atOffsets: offsets) }

    private func loadData() {
        guard let data = UserDefaults.standard.data(forKey: storageKey),
              let decoded = try? JSONDecoder().decode([SpreadTestEntry].self, from: data) else { return }
        entries = decoded
    }

    private func saveData() {
        guard let encoded = try? JSONEncoder().encode(entries) else { return }
        UserDefaults.standard.set(encoded, forKey: storageKey)
    }
}

// ======================================================
// MARK: - 3️⃣ Absorption & Residue Manager
// ======================================================
class AbsorptionResidueManager: ObservableObject {
    @Published var entries: [AbsorptionResidueEntry] = [] {
        didSet { saveData() }
    }
    private let storageKey = "AbsorptionResidueEntries"

    init() {
        loadData()
        if entries.isEmpty {
            entries = [
                AbsorptionResidueEntry(
                    oilName: "Argan Glow",
                    absorptionTestType: "Skin Test",
                    appliedAmountML: 1.2,
                    absorptionTimeMin: 12.0,
                    residueClarityScore: 86,
                    greasyFeelScore: 3.5,
                    drynessAfterAbsorptionScore: 8.0,
                    stickinessScore: 2.0,
                    shineLevelScore: 4.2,
                    afterFeelDescription: "Soft & Clean",
                    skinReaction: "None",
                    afterHoursObservation: "After 3 hrs: still smooth, no oil pooling",
                    reapplicationNeedScore: 4.0,
                    season: "Summer",
                    testedBy: "Ayesha Malik",
                    notes: "Best for daily use, clean finish."
                ),
                AbsorptionResidueEntry(
                    oilName: "Coconut Shield",
                    absorptionTestType: "Hair Test",
                    appliedAmountML: 2.5,
                    absorptionTimeMin: 28.0,
                    residueClarityScore: 55,
                    greasyFeelScore: 7.0,
                    drynessAfterAbsorptionScore: 6.0,
                    stickinessScore: 4.5,
                    shineLevelScore: 8.0,
                    afterFeelDescription: "Heavy & Shiny",
                    skinReaction: "None",
                    afterHoursObservation: "After 2 hrs: greasy feel remains",
                    reapplicationNeedScore: 2.0,
                    season: "Winter",
                    testedBy: "James Li",
                    notes: "Great shine, but residue too high for skin."
                )
            ]
            saveData()
        }
    }

    func addItem(_ item: AbsorptionResidueEntry) { entries.append(item) }
    func updateItem(_ item: AbsorptionResidueEntry) {
        if let i = entries.firstIndex(where: { $0.id == item.id }) { entries[i] = item }
    }
    func deleteItem(at offsets: IndexSet) { entries.remove(atOffsets: offsets) }

    private func loadData() {
        guard let data = UserDefaults.standard.data(forKey: storageKey),
              let decoded = try? JSONDecoder().decode([AbsorptionResidueEntry].self, from: data) else { return }
        entries = decoded
    }

    private func saveData() {
        guard let encoded = try? JSONEncoder().encode(entries) else { return }
        UserDefaults.standard.set(encoded, forKey: storageKey)
    }
}

// ======================================================
// MARK: - 4️⃣ Scent Evolution Manager
// ======================================================
class ScentEvolutionManager: ObservableObject {
    @Published var entries: [ScentEvolutionEntry] = [] {
        didSet { saveData() }
    }
    private let storageKey = "ScentEvolutionEntries"

    init() {
        loadData()
        if entries.isEmpty {
            entries = [
                ScentEvolutionEntry(
                    oilName: "Argan Glow",
                    scentStartProfile: "Warm Nutty",
                    scentAfter10Min: "Soft Sweet",
                    scentAfter30Min: "Clean & Mild",
                    scentAfter1Hour: "Barely Present",
                    scentAfter3Hours: "None",
                    intensityStart: 7.0,
                    intensityPeak: 8.2,
                    peakTimeMin: 8.0,
                    dryDownScent: "Clean",
                    longevityHours: 1.5,
                    projectionDistanceCM: 40,
                    scentStabilityScore: 78,
                    temperatureEffectOnScent: "More noticeable in warmth",
                    moodImpact: "Relaxing",
                    ratedBy: "M. Siddiqui",
                    notes: "Pleasant but short-lived."
                ),
                ScentEvolutionEntry(
                    oilName: "Coconut Shield",
                    scentStartProfile: "Strong Coconut",
                    scentAfter10Min: "Sweet Vanilla",
                    scentAfter30Min: "Warm Tropical",
                    scentAfter1Hour: "Soft Coconut",
                    scentAfter3Hours: "Very Mild",
                    intensityStart: 9.0,
                    intensityPeak: 9.5,
                    peakTimeMin: 5.0,
                    dryDownScent: "Vanilla Coconut",
                    longevityHours: 4.0,
                    projectionDistanceCM: 60,
                    scentStabilityScore: 90,
                    temperatureEffectOnScent: "Stronger in heat, fades quicker",
                    moodImpact: "Energizing",
                    ratedBy: "R. Farooq",
                    notes: "Strong scent, excellent longevity."
                )
            ]
            saveData()
        }
    }

    func addItem(_ item: ScentEvolutionEntry) { entries.append(item) }
    func updateItem(_ item: ScentEvolutionEntry) {
        if let i = entries.firstIndex(where: { $0.id == item.id }) { entries[i] = item }
    }
    func deleteItem(at offsets: IndexSet) { entries.remove(atOffsets: offsets) }

    private func loadData() {
        guard let data = UserDefaults.standard.data(forKey: storageKey),
              let decoded = try? JSONDecoder().decode([ScentEvolutionEntry].self, from: data) else { return }
        entries = decoded
    }

    private func saveData() {
        guard let encoded = try? JSONEncoder().encode(entries) else { return }
        UserDefaults.standard.set(encoded, forKey: storageKey)
    }
}
