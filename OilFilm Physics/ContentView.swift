import SwiftUI

struct ContentView: View {
    
    // MARK: - Managers
    @StateObject private var oilManager = OilManager()
    @StateObject private var spreadManager = SpreadTestManager()
    @StateObject private var absorptionManager = AbsorptionResidueManager()
    @StateObject private var scentManager = ScentEvolutionManager()
    
    var body: some View {
        TabView {
            
            // 1️⃣ Oil Journal
            OilListView()
                .environmentObject(oilManager)
                .tabItem {
                    Label("Oils", systemImage: "drop.fill")
                }
            
            // 2️⃣ Spread Tests
            SpreadTestListView()
                .environmentObject(spreadManager)
                .tabItem {
                    Label("Spread", systemImage: "waveform.path.ecg")
                }
            
            // 3️⃣ Absorption & Residue
            AbsorptionResidueListView()
                .environmentObject(absorptionManager)
                .tabItem {
                    Label("Absorb", systemImage: "timer")
                }
            
            // 4️⃣ Scent Evolution
            ScentEvolutionListView()
                .environmentObject(scentManager)
                .tabItem {
                    Label("Scent", systemImage: "wind")
                }
        }
        .accentColor(.yellow)
    }
}
