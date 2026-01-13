import SwiftUI

// MARK: - 🎰 Delete Menu Helper
func deleteMenu(entry: OilEntry, entries: [OilEntry], delete: @escaping (IndexSet) -> Void) -> some View {
    Button(role: .destructive) {
        if let index = entries.firstIndex(where: { $0.id == entry.id }) {
            delete(IndexSet(integer: index))
        }
    } label: {
        Label("Delete", systemImage: "trash")
    }
}

// MARK: - 🎰 Casino Color Palette
extension Color {
    static let casinoGold = Color(hex: "FFD700")
    static let casinoPurple = Color(hex: "9B59B6")
    static let casinoRed = Color(hex: "E74C3C")
    static let casinoCyan = Color(hex: "00F5FF")
    static let casinoMagenta = Color(hex: "FF00FF")
    static let casinoDarkBg = Color(hex: "0A0A0F")
    static let casinoCardBg = Color(hex: "1A1A2E")
    static let neonGreen = Color(hex: "39FF14")
    static let neonPink = Color(hex: "FF10F0")
    static let neonOrange = Color(hex: "FF6600")
}

// MARK: - 🎰 Casino Oil List View
struct OilListView: View {
    @EnvironmentObject var manager: OilManager
    @State private var showAdd = false
    @State private var pulseAnimation = false
    
    var body: some View {
        NavigationView {
            ZStack {
                // Casino Background
                CasinoBackground()
                
                ScrollView {
                    VStack(spacing: 24) {
                        // Premium Header
                        CasinoHeaderView()
                            .padding(.top, 20)
                        
                        // Oil Cards
                        LazyVStack(spacing: 20) {
                            ForEach(manager.entries) { entry in
                                NavigationLink {
                                    AddEditOilView(entryToEdit: entry)
                                        .environmentObject(manager)
                                } label: {
                                    CasinoOilCard(entry: entry)
                                        .contextMenu {
                                            Button(role: .destructive) {
                                                if let index = manager.entries.firstIndex(where: { $0.id == entry.id }) {
                                                    manager.deleteItem(at: IndexSet(integer: index))
                                                }
                                            } label: {
                                                Label("Delete", systemImage: "trash")
                                            }
                                        }
                                }
                                .buttonStyle(.plain)
                            }
                        }
                        .padding(.horizontal, 20)
                        .padding(.bottom, 120)
                    }
                }
                
                // Floating Add Button
                VStack {
                    Spacer()
                    HStack {
                        Spacer()
                        CasinoAddButton(action: { showAdd = true })
                            .padding(.trailing, 24)
                            .padding(.bottom, 24)
                    }
                }
            }
            .navigationBarHidden(true)
            .sheet(isPresented: $showAdd) {
                AddEditOilView(entryToEdit: nil)
                    .environmentObject(manager)
            }
        }
        .preferredColorScheme(.dark)
    }
}

// MARK: - 🎰 Casino Header
struct CasinoHeaderView: View {
    var body: some View {
        VStack(spacing: 8) {
            HStack {
                Image(systemName: "sparkles")
                    .font(.title2)
                    .foregroundStyle(
                        LinearGradient(
                            colors: [.casinoGold, .casinoCyan],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                
                Text("OIL CASINO")
                    .font(.system(size: 32, weight: .black, design: .rounded))
                    .foregroundStyle(
                        LinearGradient(
                            colors: [.casinoGold, .neonPink, .casinoCyan],
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                    )
                
                Image(systemName: "sparkles")
                    .font(.title2)
                    .foregroundStyle(
                        LinearGradient(
                            colors: [.casinoCyan, .casinoGold],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
            }
            
            Text("Premium Collection")
                .font(.system(size: 14, weight: .semibold))
                .foregroundColor(.casinoCyan)
                .tracking(3)
        }
        .padding(.horizontal)
    }
}

// MARK: - 🎰 Casino Oil Card
struct CasinoOilCard: View {
    let entry: OilEntry
    
    var body: some View {
        ZStack {
            // Card Background with Neon Border
            RoundedRectangle(cornerRadius: 20)
                .fill(
                    LinearGradient(
                        colors: [
                            Color.casinoCardBg.opacity(0.95),
                            Color.casinoCardBg.opacity(0.8)
                        ],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .overlay(
                    RoundedRectangle(cornerRadius: 20)
                        .stroke(
                            LinearGradient(
                                colors: [.casinoGold, .neonPink, .casinoCyan, .casinoGold],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            ),
                            lineWidth: 2
                        )
                        .shadow(color: .casinoGold.opacity(0.5), radius: 10)
                        .shadow(color: .neonPink.opacity(0.3), radius: 15)
                )
            
            VStack(spacing: 16) {
                // Header Section
                HStack(spacing: 12) {
                    // Icon Container
                    ZStack {
                        Circle()
                            .fill(
                                LinearGradient(
                                    colors: [.casinoGold, .neonOrange],
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                )
                            )
                            .frame(width: 50, height: 50)
                            .shadow(color: .casinoGold.opacity(0.6), radius: 8)
                        
                        Image(systemName: "drop.fill")
                            .font(.system(size: 24, weight: .bold))
                            .foregroundColor(.white)
                    }
                    
                    VStack(alignment: .leading, spacing: 4) {
                        Text(entry.oilName)
                            .font(.system(size: 22, weight: .bold, design: .rounded))
                            .foregroundStyle(
                                LinearGradient(
                                    colors: [.white, .casinoCyan],
                                    startPoint: .leading,
                                    endPoint: .trailing
                                )
                            )
                        
                        HStack(spacing: 6) {
                            Text(entry.oilType)
                                .font(.system(size: 13, weight: .semibold))
                                .foregroundColor(.neonGreen)
                            
                            Text("•")
                                .foregroundColor(.casinoCyan)
                            
                            Text(entry.viscosityFeel)
                                .font(.system(size: 13, weight: .semibold))
                                .foregroundColor(.casinoCyan)
                        }
                    }
                    
                    Spacer()
                    
                    // Comfort Rating Badge
                    VStack(spacing: 2) {
                        Image(systemName: "star.fill")
                            .font(.system(size: 16))
                            .foregroundColor(.casinoGold)
                        
                        Text(String(format: "%.1f", entry.comfortRating))
                            .font(.system(size: 14, weight: .bold))
                            .foregroundColor(.casinoGold)
                    }
                    .padding(8)
                    .background(
                        RoundedRectangle(cornerRadius: 10)
                            .fill(Color.casinoGold.opacity(0.15))
                            .overlay(
                                RoundedRectangle(cornerRadius: 10)
                                    .stroke(Color.casinoGold, lineWidth: 1)
                            )
                    )
                }
                .padding(.horizontal, 18)
                .padding(.top, 18)
                
                // Stats Row - Slot Machine Style
                HStack(spacing: 12) {
                    CasinoStatBox(
                        icon: "ruler",
                        value: "\(Int(entry.thicknessMicron))μ",
                        label: "THICK",
                        gradient: [.casinoGold, .neonOrange]
                    )
                    
                    CasinoStatBox(
                        icon: "arrow.up.left.and.arrow.down.right",
                        value: "\(String(format: "%.1f", entry.spreadRadiusCM))cm",
                        label: "SPREAD",
                        gradient: [.neonPink, .casinoPurple]
                    )
                    
                    CasinoStatBox(
                        icon: "timer",
                        value: "\(Int(entry.absorptionTimeMin))m",
                        label: "ABSORB",
                        gradient: [.casinoCyan, .neonGreen]
                    )
                }
                .padding(.horizontal, 18)
                
                // Divider with Neon Glow
                Rectangle()
                    .fill(
                        LinearGradient(
                            colors: [.clear, .casinoCyan.opacity(0.5), .clear],
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                    )
                    .frame(height: 1)
                    .padding(.horizontal, 18)
                
                // Details Section
                VStack(spacing: 10) {
                    CasinoDetailRow(
                        icon: "wind",
                        label: "Scent",
                        value: entry.scentProfile,
                        color: .neonPink
                    )
                    
                    CasinoDetailRow(
                        icon: "thermometer",
                        label: "Temperature",
                        value: entry.temperatureEffect,
                        color: .casinoCyan
                    )
                    
                    CasinoDetailRow(
                        icon: "leaf.fill",
                        label: "Base Oil",
                        value: entry.baseOil,
                        color: .neonGreen
                    )
                }
                .padding(.horizontal, 18)
                .padding(.bottom, 18)
            }
        }
        .shadow(color: .casinoGold.opacity(0.3), radius: 20)
        .shadow(color: .neonPink.opacity(0.2), radius: 30)
    }
}

// MARK: - 🎰 Casino Stat Box
struct CasinoStatBox: View {
    let icon: String
    let value: String
    let label: String
    let gradient: [Color]
    
    var body: some View {
        VStack(spacing: 8) {
            Image(systemName: icon)
                .font(.system(size: 18, weight: .semibold))
                .foregroundStyle(
                    LinearGradient(
                        colors: gradient,
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
            
            Text(value)
                .font(.system(size: 18, weight: .bold, design: .rounded))
                .foregroundColor(.white)
            
            Text(label)
                .font(.system(size: 10, weight: .bold))
                .foregroundStyle(
                    LinearGradient(
                        colors: gradient,
                        startPoint: .leading,
                        endPoint: .trailing
                    )
                )
                .tracking(1)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 12)
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(Color.black.opacity(0.4))
                .overlay(
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(
                            LinearGradient(
                                colors: gradient,
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            ),
                            lineWidth: 1.5
                        )
                )
        )
    }
}

// MARK: - 🎰 Casino Detail Row
struct CasinoDetailRow: View {
    let icon: String
    let label: String
    let value: String
    let color: Color
    
    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: icon)
                .font(.system(size: 16, weight: .semibold))
                .foregroundColor(color)
                .frame(width: 24)
            
            Text(label)
                .font(.system(size: 14, weight: .semibold))
                .foregroundColor(.gray)
                .frame(width: 90, alignment: .leading)
            
            Text(value)
                .font(.system(size: 14, weight: .medium))
                .foregroundColor(.white)
                .lineLimit(1)
            
            Spacer()
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 8)
        .background(
            RoundedRectangle(cornerRadius: 8)
                .fill(Color.black.opacity(0.3))
        )
    }
}

// MARK: - 🎰 Casino Add Button
struct CasinoAddButton: View {
    let action: () -> Void
    @State private var isPressed = false
    
    var body: some View {
        Button(action: {
            action()
        }) {
            ZStack {
                Circle()
                    .fill(
                        LinearGradient(
                            colors: [.casinoGold, .neonOrange],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .frame(width: 70, height: 70)
                    .shadow(color: .casinoGold.opacity(0.6), radius: 15)
                    .shadow(color: .neonOrange.opacity(0.4), radius: 25)
                
                Circle()
                    .stroke(
                        LinearGradient(
                            colors: [.casinoCyan, .neonPink],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        ),
                        lineWidth: 3
                    )
                    .frame(width: 70, height: 70)
                
                Image(systemName: "plus")
                    .font(.system(size: 30, weight: .bold))
                    .foregroundColor(.white)
            }
            .scaleEffect(isPressed ? 0.9 : 1.0)
        }
        .buttonStyle(PressEffectButtonStyle(isPressed: $isPressed))
    }
}

struct PressEffectButtonStyle: ButtonStyle {
    @Binding var isPressed: Bool
    
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .onChange(of: configuration.isPressed) { newValue in
                isPressed = newValue
            }
    }
}

// MARK: - 🎰 Casino Background
struct CasinoBackground: View {
    var body: some View {
        ZStack {
            // Base Dark Background
            Color.casinoDarkBg
                .ignoresSafeArea()
            
            // Gradient Overlay
            LinearGradient(
                colors: [
                    Color.casinoPurple.opacity(0.1),
                    Color.clear,
                    Color.casinoGold.opacity(0.05)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()
            
            // Subtle Grid Pattern
            GeometryReader { geometry in
                Path { path in
                    let spacing: CGFloat = 30
                    for x in stride(from: 0, to: geometry.size.width, by: spacing) {
                        path.move(to: CGPoint(x: x, y: 0))
                        path.addLine(to: CGPoint(x: x, y: geometry.size.height))
                    }
                    for y in stride(from: 0, to: geometry.size.height, by: spacing) {
                        path.move(to: CGPoint(x: 0, y: y))
                        path.addLine(to: CGPoint(x: geometry.size.width, y: y))
                    }
                }
                .stroke(Color.casinoCyan.opacity(0.03), lineWidth: 0.5)
            }
            .ignoresSafeArea()
        }
    }
}

// MARK: - Color Hex Extension
extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let a, r, g, b: UInt64
        switch hex.count {
        case 3:
            (a, r, g, b) = (255, (int >> 8) * 17, (int >> 4 & 0xF) * 17, (int & 0xF) * 17)
        case 6:
            (a, r, g, b) = (255, int >> 16, int >> 8 & 0xFF, int & 0xFF)
        case 8:
            (a, r, g, b) = (int >> 24, int >> 16 & 0xFF, int >> 8 & 0xFF, int & 0xFF)
        default:
            (a, r, g, b) = (255, 0, 0, 0)
        }
        self.init(
            .sRGB,
            red: Double(r) / 255,
            green: Double(g) / 255,
            blue:  Double(b) / 255,
            opacity: Double(a) / 255
        )
    }
}


import SwiftUI

// ======================================================
// MARK: - 🎰 2️⃣ Spread Tests List View + Card (CASINO STYLE)
// ======================================================
struct SpreadTestListView: View {
    @EnvironmentObject var manager: SpreadTestManager
    @State private var showAdd = false
    
    var body: some View {
        NavigationView {
            ZStack {
                CasinoBackground()
                
                ScrollView {
                    VStack(spacing: 24) {
                        // Premium Header
                        CasinoSectionHeader(
                            title: "SPREAD CASINO",
                            subtitle: "Physics Analysis",
                            icon: "waveform.path.ecg"
                        )
                        .padding(.top, 20)
                        
                        // Test Cards
                        LazyVStack(spacing: 20) {
                            ForEach(manager.entries) { entry in
                                NavigationLink {
                                    AddEditSpreadTestView(entryToEdit: entry)
                                        .environmentObject(manager)
                                } label: {
                                    CasinoSpreadTestCard(entry: entry)
                                        .contextMenu {
                                            Button(role: .destructive) {
                                                if let index = manager.entries.firstIndex(where: { $0.id == entry.id }) {
                                                    manager.deleteItem(at: IndexSet(integer: index))
                                                }
                                            } label: {
                                                Label("Delete", systemImage: "trash")
                                            }
                                        }
                                }
                                .buttonStyle(.plain)
                            }
                        }
                        .padding(.horizontal, 20)
                        .padding(.bottom, 120)
                    }
                }
                
                VStack {
                    Spacer()
                    HStack {
                        Spacer()
                        CasinoAddButton(action: { showAdd = true })
                            .padding(.trailing, 24)
                            .padding(.bottom, 24)
                    }
                }
            }
            .navigationBarHidden(true)
            .sheet(isPresented: $showAdd) {
                AddEditSpreadTestView(entryToEdit: nil)
                    .environmentObject(manager)
            }
        }
        .preferredColorScheme(.dark)
    }
}

struct CasinoSpreadTestCard: View {
    let entry: SpreadTestEntry
    
    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 20)
                .fill(
                    LinearGradient(
                        colors: [
                            Color.casinoCardBg.opacity(0.95),
                            Color.casinoCardBg.opacity(0.8)
                        ],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .overlay(
                    RoundedRectangle(cornerRadius: 20)
                        .stroke(
                            LinearGradient(
                                colors: [.casinoCyan, .neonGreen, .casinoCyan],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            ),
                            lineWidth: 2
                        )
                        .shadow(color: .casinoCyan.opacity(0.5), radius: 10)
                        .shadow(color: .neonGreen.opacity(0.3), radius: 15)
                )
            
            VStack(spacing: 16) {
                // Header Section
                HStack(spacing: 12) {
                    ZStack {
                        Circle()
                            .fill(
                                LinearGradient(
                                    colors: [.casinoCyan, .neonGreen],
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                )
                            )
                            .frame(width: 50, height: 50)
                            .shadow(color: .casinoCyan.opacity(0.6), radius: 8)
                        
                        Image(systemName: "waveform.path.ecg")
                            .font(.system(size: 24, weight: .bold))
                            .foregroundColor(.white)
                    }
                    
                    VStack(alignment: .leading, spacing: 4) {
                        Text(entry.testName)
                            .font(.system(size: 22, weight: .bold, design: .rounded))
                            .foregroundStyle(
                                LinearGradient(
                                    colors: [.white, .casinoCyan],
                                    startPoint: .leading,
                                    endPoint: .trailing
                                )
                            )
                        
                        HStack(spacing: 6) {
                            Text(entry.oilUsed)
                                .font(.system(size: 13, weight: .semibold))
                                .foregroundColor(.neonGreen)
                            
                            Text("•")
                                .foregroundColor(.casinoCyan)
                            
                            Text(entry.surfaceType)
                                .font(.system(size: 13, weight: .semibold))
                                .foregroundColor(.casinoCyan)
                        }
                    }
                    
                    Spacer()
                    
                    VStack(spacing: 2) {
                        Image(systemName: "speedometer")
                            .font(.system(size: 16))
                            .foregroundColor(.neonGreen)
                        
                        Text(String(format: "%.0f", entry.spreadSpeedScore))
                            .font(.system(size: 14, weight: .bold))
                            .foregroundColor(.neonGreen)
                    }
                    .padding(8)
                    .background(
                        RoundedRectangle(cornerRadius: 10)
                            .fill(Color.neonGreen.opacity(0.15))
                            .overlay(
                                RoundedRectangle(cornerRadius: 10)
                                    .stroke(Color.neonGreen, lineWidth: 1)
                            )
                    )
                }
                .padding(.horizontal, 18)
                .padding(.top, 18)
                
                // Stats Row - Time-based Spread
                HStack(spacing: 12) {
                    CasinoStatBox(
                        icon: "timer",
                        value: "\(String(format: "%.1f", entry.spreadRadiusAfter1MinCM))cm",
                        label: "1 MIN",
                        gradient: [.casinoCyan, .neonGreen]
                    )
                    
                    CasinoStatBox(
                        icon: "timer",
                        value: "\(String(format: "%.1f", entry.spreadRadiusAfter5MinCM))cm",
                        label: "5 MIN",
                        gradient: [.neonGreen, .casinoCyan]
                    )
                    
                    CasinoStatBox(
                        icon: "timer",
                        value: "\(String(format: "%.1f", entry.spreadRadiusAfter10MinCM))cm",
                        label: "10 MIN",
                        gradient: [.casinoGold, .neonOrange]
                    )
                }
                .padding(.horizontal, 18)
                
                Rectangle()
                    .fill(
                        LinearGradient(
                            colors: [.clear, .casinoCyan.opacity(0.5), .clear],
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                    )
                    .frame(height: 1)
                    .padding(.horizontal, 18)
                
                VStack(spacing: 10) {
                    CasinoDetailRow(
                        icon: "sparkles",
                        label: "Pattern",
                        value: entry.spreadPatternType,
                        color: .neonGreen
                    )
                    
                    CasinoDetailRow(
                        icon: "thermometer.sun",
                        label: "Environment",
                        value: "\(Int(entry.temperatureCelsius))°C • \(Int(entry.humidityPercent))%",
                        color: .casinoGold
                    )
                    
                    CasinoDetailRow(
                        icon: "hand.raised.fill",
                        label: "Slip Level",
                        value: "\(String(format: "%.1f", entry.observedSlipLevel))/10",
                        color: .casinoCyan
                    )
                }
                .padding(.horizontal, 18)
                .padding(.bottom, 18)
            }
        }
        .shadow(color: .casinoCyan.opacity(0.3), radius: 20)
        .shadow(color: .neonGreen.opacity(0.2), radius: 30)
    }
}

// ======================================================
// MARK: - 🎰 3️⃣ Absorption + Residue List View + Card (CASINO STYLE)
// ======================================================
struct AbsorptionResidueListView: View {
    @EnvironmentObject var manager: AbsorptionResidueManager
    @State private var showAdd = false
    
    var body: some View {
        NavigationView {
            ZStack {
                CasinoBackground()
                
                ScrollView {
                    VStack(spacing: 24) {
                        CasinoSectionHeader(
                            title: "ABSORB CASINO",
                            subtitle: "Residue Analysis",
                            icon: "timer"
                        )
                        .padding(.top, 20)
                        
                        LazyVStack(spacing: 20) {
                            ForEach(manager.entries) { entry in
                                NavigationLink {
                                    AddEditAbsorptionResidueView(entryToEdit: entry)
                                        .environmentObject(manager)
                                } label: {
                                    CasinoAbsorptionCard(entry: entry)
                                        .contextMenu {
                                            Button(role: .destructive) {
                                                if let index = manager.entries.firstIndex(where: { $0.id == entry.id }) {
                                                    manager.deleteItem(at: IndexSet(integer: index))
                                                }
                                            } label: {
                                                Label("Delete", systemImage: "trash")
                                            }
                                        }
                                }
                                .buttonStyle(.plain)
                            }
                        }
                        .padding(.horizontal, 20)
                        .padding(.bottom, 120)
                    }
                }
                
                VStack {
                    Spacer()
                    HStack {
                        Spacer()
                        CasinoAddButton(action: { showAdd = true })
                            .padding(.trailing, 24)
                            .padding(.bottom, 24)
                    }
                }
            }
            .navigationBarHidden(true)
            .sheet(isPresented: $showAdd) {
                AddEditAbsorptionResidueView(entryToEdit: nil)
                    .environmentObject(manager)
            }
        }
        .preferredColorScheme(.dark)
    }
}

struct CasinoAbsorptionCard: View {
    let entry: AbsorptionResidueEntry
    
    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 20)
                .fill(
                    LinearGradient(
                        colors: [
                            Color.casinoCardBg.opacity(0.95),
                            Color.casinoCardBg.opacity(0.8)
                        ],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .overlay(
                    RoundedRectangle(cornerRadius: 20)
                        .stroke(
                            LinearGradient(
                                colors: [.neonPink, .casinoPurple, .neonPink],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            ),
                            lineWidth: 2
                        )
                        .shadow(color: .neonPink.opacity(0.5), radius: 10)
                        .shadow(color: .casinoPurple.opacity(0.3), radius: 15)
                )
            
            VStack(spacing: 16) {
                HStack(spacing: 12) {
                    ZStack {
                        Circle()
                            .fill(
                                LinearGradient(
                                    colors: [.neonPink, .casinoPurple],
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                )
                            )
                            .frame(width: 50, height: 50)
                            .shadow(color: .neonPink.opacity(0.6), radius: 8)
                        
                        Image(systemName: "timer")
                            .font(.system(size: 24, weight: .bold))
                            .foregroundColor(.white)
                    }
                    
                    VStack(alignment: .leading, spacing: 4) {
                        Text(entry.oilName)
                            .font(.system(size: 22, weight: .bold, design: .rounded))
                            .foregroundStyle(
                                LinearGradient(
                                    colors: [.white, .neonPink],
                                    startPoint: .leading,
                                    endPoint: .trailing
                                )
                            )
                        
                        Text(entry.absorptionTestType)
                            .font(.system(size: 13, weight: .semibold))
                            .foregroundColor(.casinoPurple)
                    }
                    
                    Spacer()
                    
                    VStack(spacing: 2) {
                        Image(systemName: "checkmark.seal.fill")
                            .font(.system(size: 16))
                            .foregroundColor(.neonPink)
                        
                        Text(String(format: "%.0f", entry.residueClarityScore))
                            .font(.system(size: 14, weight: .bold))
                            .foregroundColor(.neonPink)
                    }
                    .padding(8)
                    .background(
                        RoundedRectangle(cornerRadius: 10)
                            .fill(Color.neonPink.opacity(0.15))
                            .overlay(
                                RoundedRectangle(cornerRadius: 10)
                                    .stroke(Color.neonPink, lineWidth: 1)
                            )
                    )
                }
                .padding(.horizontal, 18)
                .padding(.top, 18)
                
                HStack(spacing: 12) {
                    CasinoStatBox(
                        icon: "clock",
                        value: "\(Int(entry.absorptionTimeMin))m",
                        label: "ABSORB",
                        gradient: [.neonPink, .casinoPurple]
                    )
                    
                    CasinoStatBox(
                        icon: "drop.fill",
                        value: "\(String(format: "%.1f", entry.greasyFeelScore))",
                        label: "GREASY",
                        gradient: [.casinoGold, .neonOrange]
                    )
                    
                    CasinoStatBox(
                        icon: "hand.raised",
                        value: "\(String(format: "%.1f", entry.stickinessScore))",
                        label: "STICKY",
                        gradient: [.casinoCyan, .neonGreen]
                    )
                }
                .padding(.horizontal, 18)
                
                Rectangle()
                    .fill(
                        LinearGradient(
                            colors: [.clear, .neonPink.opacity(0.5), .clear],
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                    )
                    .frame(height: 1)
                    .padding(.horizontal, 18)
                
                VStack(spacing: 10) {
                    CasinoDetailRow(
                        icon: "sun.max.fill",
                        label: "Shine",
                        value: "\(String(format: "%.1f", entry.shineLevelScore))/10",
                        color: .casinoGold
                    )
                    
                    CasinoDetailRow(
                        icon: "hand.raised.fill",
                        label: "After Feel",
                        value: entry.afterFeelDescription,
                        color: .neonGreen
                    )
                    
                    CasinoDetailRow(
                        icon: "snowflake",
                        label: "Season",
                        value: entry.season,
                        color: .casinoCyan
                    )
                }
                .padding(.horizontal, 18)
                .padding(.bottom, 18)
            }
        }
        .shadow(color: .neonPink.opacity(0.3), radius: 20)
        .shadow(color: .casinoPurple.opacity(0.2), radius: 30)
    }
}

// ======================================================
// MARK: - 🎰 4️⃣ Scent Evolution List View + Card (CASINO STYLE)
// ======================================================
struct ScentEvolutionListView: View {
    @EnvironmentObject var manager: ScentEvolutionManager
    @State private var showAdd = false
    
    var body: some View {
        NavigationView {
            ZStack {
                CasinoBackground()
                
                ScrollView {
                    VStack(spacing: 24) {
                        CasinoSectionHeader(
                            title: "SCENT CASINO",
                            subtitle: "Timeline Evolution",
                            icon: "wind"
                        )
                        .padding(.top, 20)
                        
                        LazyVStack(spacing: 20) {
                            ForEach(manager.entries) { entry in
                                NavigationLink {
                                    AddEditScentEvolutionView(entryToEdit: entry)
                                        .environmentObject(manager)
                                } label: {
                                    CasinoScentCard(entry: entry)
                                        .contextMenu {
                                            Button(role: .destructive) {
                                                if let index = manager.entries.firstIndex(where: { $0.id == entry.id }) {
                                                    manager.deleteItem(at: IndexSet(integer: index))
                                                }
                                            } label: {
                                                Label("Delete", systemImage: "trash")
                                            }
                                        }
                                }
                                .buttonStyle(.plain)
                            }
                        }
                        .padding(.horizontal, 20)
                        .padding(.bottom, 120)
                    }
                }
                
                VStack {
                    Spacer()
                    HStack {
                        Spacer()
                        CasinoAddButton(action: { showAdd = true })
                            .padding(.trailing, 24)
                            .padding(.bottom, 24)
                    }
                }
            }
            .navigationBarHidden(true)
            .sheet(isPresented: $showAdd) {
                AddEditScentEvolutionView(entryToEdit: nil)
                    .environmentObject(manager)
            }
        }
        .preferredColorScheme(.dark)
    }
}

struct CasinoScentCard: View {
    let entry: ScentEvolutionEntry
    
    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 20)
                .fill(
                    LinearGradient(
                        colors: [
                            Color.casinoCardBg.opacity(0.95),
                            Color.casinoCardBg.opacity(0.8)
                        ],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .overlay(
                    RoundedRectangle(cornerRadius: 20)
                        .stroke(
                            LinearGradient(
                                colors: [.neonGreen, .casinoCyan, .neonGreen],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            ),
                            lineWidth: 2
                        )
                        .shadow(color: .neonGreen.opacity(0.5), radius: 10)
                        .shadow(color: .casinoCyan.opacity(0.3), radius: 15)
                )
            
            VStack(spacing: 16) {
                HStack(spacing: 12) {
                    ZStack {
                        Circle()
                            .fill(
                                LinearGradient(
                                    colors: [.neonGreen, .casinoCyan],
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                )
                            )
                            .frame(width: 50, height: 50)
                            .shadow(color: .neonGreen.opacity(0.6), radius: 8)
                        
                        Image(systemName: "wind")
                            .font(.system(size: 24, weight: .bold))
                            .foregroundColor(.white)
                    }
                    
                    VStack(alignment: .leading, spacing: 4) {
                        Text(entry.oilName)
                            .font(.system(size: 22, weight: .bold, design: .rounded))
                            .foregroundStyle(
                                LinearGradient(
                                    colors: [.white, .neonGreen],
                                    startPoint: .leading,
                                    endPoint: .trailing
                                )
                            )
                        
                        Text(entry.scentStartProfile)
                            .font(.system(size: 13, weight: .semibold))
                            .foregroundColor(.casinoCyan)
                    }
                    
                    Spacer()
                    
                    VStack(spacing: 2) {
                        Image(systemName: "heart.fill")
                            .font(.system(size: 16))
                            .foregroundColor(.neonGreen)
                        
                        Text(String(format: "%.1f", entry.intensityPeak))
                            .font(.system(size: 14, weight: .bold))
                            .foregroundColor(.neonGreen)
                    }
                    .padding(8)
                    .background(
                        RoundedRectangle(cornerRadius: 10)
                            .fill(Color.neonGreen.opacity(0.15))
                            .overlay(
                                RoundedRectangle(cornerRadius: 10)
                                    .stroke(Color.neonGreen, lineWidth: 1)
                            )
                    )
                }
                .padding(.horizontal, 18)
                .padding(.top, 18)
                
                HStack(spacing: 12) {
                    CasinoStatBox(
                        icon: "arrow.up.circle",
                        value: "\(String(format: "%.1f", entry.intensityStart))",
                        label: "START",
                        gradient: [.neonGreen, .casinoCyan]
                    )
                    
                    CasinoStatBox(
                        icon: "chart.line.uptrend.xyaxis",
                        value: "\(String(format: "%.1f", entry.intensityPeak))",
                        label: "PEAK",
                        gradient: [.casinoCyan, .casinoGold]
                    )
                    
                    CasinoStatBox(
                        icon: "clock.fill",
                        value: "\(String(format: "%.1f", entry.longevityHours))h",
                        label: "LASTING",
                        gradient: [.casinoGold, .neonOrange]
                    )
                }
                .padding(.horizontal, 18)
                
                Rectangle()
                    .fill(
                        LinearGradient(
                            colors: [.clear, .neonGreen.opacity(0.5), .clear],
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                    )
                    .frame(height: 1)
                    .padding(.horizontal, 18)
                
                VStack(spacing: 10) {
                    CasinoDetailRow(
                        icon: "clock.fill",
                        label: "Peak Time",
                        value: "\(Int(entry.peakTimeMin)) min",
                        color: .casinoGold
                    )
                    
                    CasinoDetailRow(
                        icon: "sparkles",
                        label: "Dry Down",
                        value: entry.dryDownScent,
                        color: .neonPink
                    )
                    
                    CasinoDetailRow(
                        icon: "face.smiling",
                        label: "Mood",
                        value: entry.moodImpact,
                        color: .casinoCyan
                    )
                }
                .padding(.horizontal, 18)
                .padding(.bottom, 18)
            }
        }
        .shadow(color: .neonGreen.opacity(0.3), radius: 20)
        .shadow(color: .casinoCyan.opacity(0.2), radius: 30)
    }
}

// ======================================================
// MARK: - 🎰 Reusable Casino Section Header
// ======================================================
struct CasinoSectionHeader: View {
    let title: String
    let subtitle: String
    let icon: String
    
    var body: some View {
        VStack(spacing: 8) {
            HStack {
                Image(systemName: "sparkles")
                    .font(.title2)
                    .foregroundStyle(
                        LinearGradient(
                            colors: [.casinoGold, .casinoCyan],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                
                Text(title)
                    .font(.system(size: 32, weight: .black, design: .rounded))
                    .foregroundStyle(
                        LinearGradient(
                            colors: [.casinoGold, .neonPink, .casinoCyan],
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                    )
                
                Image(systemName: "sparkles")
                    .font(.title2)
                    .foregroundStyle(
                        LinearGradient(
                            colors: [.casinoCyan, .casinoGold],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
            }
            
            Text(subtitle)
                .font(.system(size: 14, weight: .semibold))
                .foregroundColor(.casinoCyan)
                .tracking(3)
        }
        .padding(.horizontal)
    }
}
