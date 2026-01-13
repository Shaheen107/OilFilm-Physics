import SwiftUI

// ======================================================
// MARK: - 🔧 Shared Date Helpers
// ======================================================
private func fmtDate(_ d: Date) -> String {
    let f = DateFormatter()
    f.dateFormat = "yyyy-MM-dd"
    return f.string(from: d)
}

private func parseDate(_ s: String) -> Date {
    let f = DateFormatter()
    f.dateFormat = "yyyy-MM-dd"
    return f.date(from: s) ?? Date()
}

// ======================================================
// MARK: - 1️⃣ Add/Edit Oil Entry View
// ======================================================
struct AddEditOilView: View {
    @EnvironmentObject var manager: OilManager
    @Environment(\.dismiss) var dismiss
    
    let entryToEdit: OilEntry?
    
    @State private var oilName = ""
    @State private var oilType = ""
    @State private var baseOil = ""
    @State private var viscosityFeel = ""
    @State private var thicknessMicron = ""
    @State private var spreadRadiusCM = ""
    @State private var absorptionTimeMin = ""
    @State private var scentProfile = ""
    @State private var scentEvolution = ""
    @State private var temperatureEffect = ""
    @State private var appliedAmountML = ""
    @State private var appliedOnArea = ""
    @State private var applicationDate = Date()
    @State private var comfortRating = ""
    @State private var notes = ""
    
    var body: some View {
        NavigationView {
            Form {
                Section("Oil Info") {
                    TextField("Oil Name", text: $oilName)
                    TextField("Oil Type", text: $oilType)
                    TextField("Base Oil", text: $baseOil)
                    TextField("Viscosity Feel", text: $viscosityFeel)
                }
                
                Section("Film Behavior") {
                    TextField("Thickness (micron)", text: $thicknessMicron).keyboardType(.decimalPad)
                    TextField("Spread Radius (cm)", text: $spreadRadiusCM).keyboardType(.decimalPad)
                    TextField("Absorption Time (min)", text: $absorptionTimeMin).keyboardType(.decimalPad)
                }
                
                Section("Scent + Temperature") {
                    TextField("Scent Profile", text: $scentProfile)
                    TextField("Scent Evolution", text: $scentEvolution)
                    TextField("Temperature Effect", text: $temperatureEffect)
                }
                
                Section("Application") {
                    TextField("Applied Amount (ml)", text: $appliedAmountML).keyboardType(.decimalPad)
                    TextField("Applied On Area", text: $appliedOnArea)
                    DatePicker("Application Date", selection: $applicationDate, displayedComponents: .date)
                    TextField("Comfort Rating (0-10)", text: $comfortRating).keyboardType(.decimalPad)
                }
                
                Section("Notes") {
                    TextField("Notes", text: $notes)
                }
            }
            .navigationTitle(entryToEdit == nil ? "Add Oil" : "Edit Oil")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") { save() }
                }
            }
            .onAppear(perform: populate)
        }
    }
    
    private func populate() {
        guard let e = entryToEdit else { return }
        oilName = e.oilName
        oilType = e.oilType
        baseOil = e.baseOil
        viscosityFeel = e.viscosityFeel
        thicknessMicron = String(e.thicknessMicron)
        spreadRadiusCM = String(e.spreadRadiusCM)
        absorptionTimeMin = String(e.absorptionTimeMin)
        scentProfile = e.scentProfile
        scentEvolution = e.scentEvolution
        temperatureEffect = e.temperatureEffect
        appliedAmountML = String(e.appliedAmountML)
        appliedOnArea = e.appliedOnArea
        applicationDate = parseDate(e.applicationTime)
        comfortRating = String(e.comfortRating)
        notes = e.notes
    }
    
    private func save() {
        let newEntry = OilEntry(
            oilName: oilName,
            oilType: oilType,
            baseOil: baseOil,
            viscosityFeel: viscosityFeel,
            thicknessMicron: Double(thicknessMicron) ?? 0,
            spreadRadiusCM: Double(spreadRadiusCM) ?? 0,
            absorptionTimeMin: Double(absorptionTimeMin) ?? 0,
            scentProfile: scentProfile,
            scentEvolution: scentEvolution,
            temperatureEffect: temperatureEffect,
            appliedAmountML: Double(appliedAmountML) ?? 0,
            appliedOnArea: appliedOnArea,
            applicationTime: fmtDate(applicationDate),
            comfortRating: Double(comfortRating) ?? 0,
            notes: notes
        )
        
        if let existing = entryToEdit {
            var updated = newEntry
            updated.id = existing.id
            manager.updateItem(updated)
        } else {
            manager.addItem(newEntry)
        }
        dismiss()
    }
}

// ======================================================
// MARK: - 2️⃣ Add/Edit Spread Test View
// ======================================================
struct AddEditSpreadTestView: View {
    @EnvironmentObject var manager: SpreadTestManager
    @Environment(\.dismiss) var dismiss
    
    let entryToEdit: SpreadTestEntry?
    
    @State private var testName = ""
    @State private var oilUsed = ""
    @State private var surfaceType = ""
    @State private var initialDropSizeML = ""
    @State private var spread1 = ""
    @State private var spread5 = ""
    @State private var spread10 = ""
    @State private var spreadPatternType = ""
    @State private var spreadSpeedScore = ""
    @State private var thicknessStabilityScore = ""
    @State private var temperatureCelsius = ""
    @State private var humidityPercent = ""
    @State private var observedSlipLevel = ""
    @State private var residueLevel = ""
    @State private var testedBy = ""
    @State private var notes = ""
    
    var body: some View {
        NavigationView {
            Form {
                Section("Test Info") {
                    TextField("Test Name", text: $testName)
                    TextField("Oil Used", text: $oilUsed)
                    TextField("Surface Type", text: $surfaceType)
                }
                
                Section("Spread Data") {
                    TextField("Drop Size (ml)", text: $initialDropSizeML).keyboardType(.decimalPad)
                    TextField("Radius after 1 min (cm)", text: $spread1).keyboardType(.decimalPad)
                    TextField("Radius after 5 min (cm)", text: $spread5).keyboardType(.decimalPad)
                    TextField("Radius after 10 min (cm)", text: $spread10).keyboardType(.decimalPad)
                    TextField("Spread Pattern", text: $spreadPatternType)
                }
                
                Section("Physics Scores") {
                    TextField("Spread Speed Score", text: $spreadSpeedScore).keyboardType(.decimalPad)
                    TextField("Thickness Stability Score", text: $thicknessStabilityScore).keyboardType(.decimalPad)
                    TextField("Slip Level (0-10)", text: $observedSlipLevel).keyboardType(.decimalPad)
                    TextField("Residue Level (0-10)", text: $residueLevel).keyboardType(.decimalPad)
                }
                
                Section("Environment") {
                    TextField("Temperature (°C)", text: $temperatureCelsius).keyboardType(.decimalPad)
                    TextField("Humidity (%)", text: $humidityPercent).keyboardType(.decimalPad)
                }
                
                Section("Notes") {
                    TextField("Tested By", text: $testedBy)
                    TextField("Notes", text: $notes)
                }
            }
            .navigationTitle(entryToEdit == nil ? "Add Spread Test" : "Edit Spread Test")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) { Button("Cancel") { dismiss() } }
                ToolbarItem(placement: .confirmationAction) { Button("Save") { save() } }
            }
            .onAppear(perform: populate)
        }
    }
    
    private func populate() {
        guard let e = entryToEdit else { return }
        testName = e.testName
        oilUsed = e.oilUsed
        surfaceType = e.surfaceType
        initialDropSizeML = String(e.initialDropSizeML)
        spread1 = String(e.spreadRadiusAfter1MinCM)
        spread5 = String(e.spreadRadiusAfter5MinCM)
        spread10 = String(e.spreadRadiusAfter10MinCM)
        spreadPatternType = e.spreadPatternType
        spreadSpeedScore = String(e.spreadSpeedScore)
        thicknessStabilityScore = String(e.thicknessStabilityScore)
        temperatureCelsius = String(e.temperatureCelsius)
        humidityPercent = String(e.humidityPercent)
        observedSlipLevel = String(e.observedSlipLevel)
        residueLevel = String(e.residueLevel)
        testedBy = e.testedBy
        notes = e.notes
    }
    
    private func save() {
        let newEntry = SpreadTestEntry(
            testName: testName,
            oilUsed: oilUsed,
            surfaceType: surfaceType,
            initialDropSizeML: Double(initialDropSizeML) ?? 0,
            spreadRadiusAfter1MinCM: Double(spread1) ?? 0,
            spreadRadiusAfter5MinCM: Double(spread5) ?? 0,
            spreadRadiusAfter10MinCM: Double(spread10) ?? 0,
            spreadPatternType: spreadPatternType,
            spreadSpeedScore: Double(spreadSpeedScore) ?? 0,
            thicknessStabilityScore: Double(thicknessStabilityScore) ?? 0,
            temperatureCelsius: Double(temperatureCelsius) ?? 0,
            humidityPercent: Double(humidityPercent) ?? 0,
            observedSlipLevel: Double(observedSlipLevel) ?? 0,
            residueLevel: Double(residueLevel) ?? 0,
            testedBy: testedBy,
            notes: notes
        )
        
        if let existing = entryToEdit {
            var updated = newEntry
            updated.id = existing.id
            manager.updateItem(updated)
        } else {
            manager.addItem(newEntry)
        }
        dismiss()
    }
}

// ======================================================
// MARK: - 3️⃣ Add/Edit Absorption Residue View
// ======================================================
struct AddEditAbsorptionResidueView: View {
    @EnvironmentObject var manager: AbsorptionResidueManager
    @Environment(\.dismiss) var dismiss
    
    let entryToEdit: AbsorptionResidueEntry?
    
    @State private var oilName = ""
    @State private var absorptionTestType = ""
    @State private var appliedAmountML = ""
    @State private var absorptionTimeMin = ""
    @State private var residueClarityScore = ""
    @State private var greasyFeelScore = ""
    @State private var drynessScore = ""
    @State private var stickinessScore = ""
    @State private var shineScore = ""
    @State private var afterFeel = ""
    @State private var skinReaction = ""
    @State private var afterHoursObservation = ""
    @State private var reapplicationNeedScore = ""
    @State private var season = ""
    @State private var testedBy = ""
    @State private var notes = ""
    
    var body: some View {
        NavigationView {
            Form {
                Section("Test Info") {
                    TextField("Oil Name", text: $oilName)
                    TextField("Test Type", text: $absorptionTestType)
                    TextField("Applied Amount (ml)", text: $appliedAmountML).keyboardType(.decimalPad)
                    TextField("Absorption Time (min)", text: $absorptionTimeMin).keyboardType(.decimalPad)
                }
                
                Section("Scores") {
                    TextField("Residue Clarity (0-100)", text: $residueClarityScore).keyboardType(.decimalPad)
                    TextField("Greasy Feel (0-10)", text: $greasyFeelScore).keyboardType(.decimalPad)
                    TextField("Dryness (0-10)", text: $drynessScore).keyboardType(.decimalPad)
                    TextField("Stickiness (0-10)", text: $stickinessScore).keyboardType(.decimalPad)
                    TextField("Shine (0-10)", text: $shineScore).keyboardType(.decimalPad)
                }
                
                Section("Outcome") {
                    TextField("After Feel", text: $afterFeel)
                    TextField("Skin Reaction", text: $skinReaction)
                    TextField("After Hours Observation", text: $afterHoursObservation)
                    TextField("Reapply Need (0-10)", text: $reapplicationNeedScore).keyboardType(.decimalPad)
                    TextField("Season", text: $season)
                }
                
                Section("Notes") {
                    TextField("Tested By", text: $testedBy)
                    TextField("Notes", text: $notes)
                }
            }
            .navigationTitle(entryToEdit == nil ? "Add Absorption" : "Edit Absorption")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) { Button("Cancel") { dismiss() } }
                ToolbarItem(placement: .confirmationAction) { Button("Save") { save() } }
            }
            .onAppear(perform: populate)
        }
    }
    
    private func populate() {
        guard let e = entryToEdit else { return }
        oilName = e.oilName
        absorptionTestType = e.absorptionTestType
        appliedAmountML = String(e.appliedAmountML)
        absorptionTimeMin = String(e.absorptionTimeMin)
        residueClarityScore = String(e.residueClarityScore)
        greasyFeelScore = String(e.greasyFeelScore)
        drynessScore = String(e.drynessAfterAbsorptionScore)
        stickinessScore = String(e.stickinessScore)
        shineScore = String(e.shineLevelScore)
        afterFeel = e.afterFeelDescription
        skinReaction = e.skinReaction
        afterHoursObservation = e.afterHoursObservation
        reapplicationNeedScore = String(e.reapplicationNeedScore)
        season = e.season
        testedBy = e.testedBy
        notes = e.notes
    }
    
    private func save() {
        let newEntry = AbsorptionResidueEntry(
            oilName: oilName,
            absorptionTestType: absorptionTestType,
            appliedAmountML: Double(appliedAmountML) ?? 0,
            absorptionTimeMin: Double(absorptionTimeMin) ?? 0,
            residueClarityScore: Double(residueClarityScore) ?? 0,
            greasyFeelScore: Double(greasyFeelScore) ?? 0,
            drynessAfterAbsorptionScore: Double(drynessScore) ?? 0,
            stickinessScore: Double(stickinessScore) ?? 0,
            shineLevelScore: Double(shineScore) ?? 0,
            afterFeelDescription: afterFeel,
            skinReaction: skinReaction,
            afterHoursObservation: afterHoursObservation,
            reapplicationNeedScore: Double(reapplicationNeedScore) ?? 0,
            season: season,
            testedBy: testedBy,
            notes: notes
        )
        
        if let existing = entryToEdit {
            var updated = newEntry
            updated.id = existing.id
            manager.updateItem(updated)
        } else {
            manager.addItem(newEntry)
        }
        dismiss()
    }
}

// ======================================================
// MARK: - 4️⃣ Add/Edit Scent Evolution View
// ======================================================
struct AddEditScentEvolutionView: View {
    @EnvironmentObject var manager: ScentEvolutionManager
    @Environment(\.dismiss) var dismiss
    
    let entryToEdit: ScentEvolutionEntry?
    
    @State private var oilName = ""
    @State private var start = ""
    @State private var after10 = ""
    @State private var after30 = ""
    @State private var after1h = ""
    @State private var after3h = ""
    @State private var intensityStart = ""
    @State private var intensityPeak = ""
    @State private var peakTimeMin = ""
    @State private var dryDownScent = ""
    @State private var longevityHours = ""
    @State private var projectionDistanceCM = ""
    @State private var scentStabilityScore = ""
    @State private var temperatureEffect = ""
    @State private var moodImpact = ""
    @State private var ratedBy = ""
    @State private var notes = ""
    
    var body: some View {
        NavigationView {
            Form {
                Section("Oil") {
                    TextField("Oil Name", text: $oilName)
                    TextField("Start Profile", text: $start)
                    TextField("Dry Down Scent", text: $dryDownScent)
                }
                
                Section("Evolution") {
                    TextField("After 10 min", text: $after10)
                    TextField("After 30 min", text: $after30)
                    TextField("After 1 hour", text: $after1h)
                    TextField("After 3 hours", text: $after3h)
                }
                
                Section("Intensity") {
                    TextField("Intensity Start (0-10)", text: $intensityStart).keyboardType(.decimalPad)
                    TextField("Intensity Peak (0-10)", text: $intensityPeak).keyboardType(.decimalPad)
                    TextField("Peak Time (min)", text: $peakTimeMin).keyboardType(.decimalPad)
                    TextField("Longevity (hours)", text: $longevityHours).keyboardType(.decimalPad)
                    TextField("Projection (cm)", text: $projectionDistanceCM).keyboardType(.decimalPad)
                    TextField("Stability Score (0-100)", text: $scentStabilityScore).keyboardType(.decimalPad)
                }
                
                Section("Effects") {
                    TextField("Temp Effect", text: $temperatureEffect)
                    TextField("Mood Impact", text: $moodImpact)
                    TextField("Rated By", text: $ratedBy)
                }
                
                Section("Notes") {
                    TextField("Notes", text: $notes)
                }
            }
            .navigationTitle(entryToEdit == nil ? "Add Scent" : "Edit Scent")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) { Button("Cancel") { dismiss() } }
                ToolbarItem(placement: .confirmationAction) { Button("Save") { save() } }
            }
            .onAppear(perform: populate)
        }
    }
    
    private func populate() {
        guard let e = entryToEdit else { return }
        oilName = e.oilName
        start = e.scentStartProfile
        after10 = e.scentAfter10Min
        after30 = e.scentAfter30Min
        after1h = e.scentAfter1Hour
        after3h = e.scentAfter3Hours
        intensityStart = String(e.intensityStart)
        intensityPeak = String(e.intensityPeak)
        peakTimeMin = String(e.peakTimeMin)
        dryDownScent = e.dryDownScent
        longevityHours = String(e.longevityHours)
        projectionDistanceCM = String(e.projectionDistanceCM)
        scentStabilityScore = String(e.scentStabilityScore)
        temperatureEffect = e.temperatureEffectOnScent
        moodImpact = e.moodImpact
        ratedBy = e.ratedBy
        notes = e.notes
    }
    
    private func save() {
        let newEntry = ScentEvolutionEntry(
            oilName: oilName,
            scentStartProfile: start,
            scentAfter10Min: after10,
            scentAfter30Min: after30,
            scentAfter1Hour: after1h,
            scentAfter3Hours: after3h,
            intensityStart: Double(intensityStart) ?? 0,
            intensityPeak: Double(intensityPeak) ?? 0,
            peakTimeMin: Double(peakTimeMin) ?? 0,
            dryDownScent: dryDownScent,
            longevityHours: Double(longevityHours) ?? 0,
            projectionDistanceCM: Double(projectionDistanceCM) ?? 0,
            scentStabilityScore: Double(scentStabilityScore) ?? 0,
            temperatureEffectOnScent: temperatureEffect,
            moodImpact: moodImpact,
            ratedBy: ratedBy,
            notes: notes
        )
        
        if let existing = entryToEdit {
            var updated = newEntry
            updated.id = existing.id
            manager.updateItem(updated)
        } else {
            manager.addItem(newEntry)
        }
        dismiss()
    }
}
