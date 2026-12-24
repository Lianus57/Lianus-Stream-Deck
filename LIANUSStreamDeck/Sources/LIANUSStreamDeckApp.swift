import SwiftUI
import StreamDeckKit

@main
struct LIANUSStreamDeckApp: App {
    init() {
        StreamDeckSession.setUp(newDeviceHandler: { device in
            device.render(LianusDeckLayout())
        })
    }

    var body: some Scene {
        WindowGroup {
            DashboardView()
                .preferredColorScheme(.dark)
        }
    }
}

@MainActor
final class DeckState: ObservableObject {
    static let shared = DeckState()
    @Published var muted = false
    @Published var page = "main"
    @Published var streamStartedAt: Date?
    @Published var selectedScene = "Gameplay"

    func activate(_ index: Int) {
        switch page {
        case "hue":
            if index == 5 { page = "main" }
        case "scenes":
            if index == 5 { page = "main" }
            else {
                let scenes = ["Starting Soon", "Gameplay", "BRB", "Stream End"]
                if index < scenes.count { selectedScene = scenes[index] }
            }
        default:
            switch index {
            case 0: muted.toggle()
            case 2: page = "hue"
            case 5: page = "scenes"
            default: break
            }
        }
    }
}

struct LianusDeckLayout: View {
    @ObservedObject private var state = DeckState.shared

    var body: some View {
        StreamDeckLayout {
            StreamDeckKeyAreaLayout { index in
                StreamDeckKeyView { pressed in
                    if pressed { state.activate(index) }
                } content: {
                    keyContent(index)
                }
            }
        }
    }

    @ViewBuilder
    private func keyContent(_ index: Int) -> some View {
        VStack(spacing: 5) {
            Image(systemName: symbolFor(index))
                .font(.system(size: 19, weight: .bold))
            Text(titleFor(index))
                .font(.system(size: 9, weight: .bold))
                .multilineTextAlignment(.center)
                .lineLimit(2)
        }
        .foregroundStyle(.white)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(index == 0 && state.muted ? Color.red.opacity(0.85) : Color(red: 0.02, green: 0.10, blue: 0.25))
        .overlay(RoundedRectangle(cornerRadius: 7).stroke(Color.cyan.opacity(0.65), lineWidth: 1))
        .padding(2)
    }

    private func titleFor(_ index: Int) -> String {
        if state.page == "hue" {
            return ["Licht an", "Licht aus", "Heller", "Dunkler", "Farbe", "Zurück"][index]
        }
        if state.page == "scenes" {
            return ["Start", "Gameplay", "BRB", "Stream Ende", "—", "Zurück"][index]
        }
        return ["MIC\n\(state.muted ? "MUTED" : "AN")", "TWITCH\nCHAT", "HUE", "ZUSCHAUER", "STREAM\nTIMER", "SZENEN"][index]
    }

    private func symbolFor(_ index: Int) -> String {
        if state.page == "hue" { return ["lightbulb.fill", "lightbulb.slash", "sun.max.fill", "sun.min.fill", "paintpalette.fill", "arrow.uturn.backward"][index] }
        if state.page == "scenes" { return ["hourglass", "gamecontroller.fill", "pause.fill", "stop.fill", "minus", "arrow.uturn.backward"][index] }
        return ["mic.slash.fill", "bubble.left.fill", "lightbulb.fill", "eye.fill", "timer", "rectangle.3.group.fill"][index]
    }
}

struct DashboardView: View {
    @ObservedObject private var state = DeckState.shared
    @State private var now = Date()
    private let ticker = Timer.publish(every: 1, on: .main, in: .common).autoconnect()

    var body: some View {
        ZStack {
            LinearGradient(colors: [Color(red: 0.015, green: 0.035, blue: 0.09), .black], startPoint: .topLeading, endPoint: .bottomTrailing).ignoresSafeArea()
            ScrollView {
                VStack(spacing: 22) {
                    VStack(spacing: 4) {
                        Text("LIANUS").font(.system(size: 34, weight: .black, design: .rounded)).tracking(5).foregroundStyle(.cyan)
                        Text("STREAM DECK MINI").font(.caption.weight(.bold)).tracking(3).foregroundStyle(.white.opacity(0.65))
                    }
                    HStack {
                        Label(StreamDeckSession.instance.devices.isEmpty ? "Kein Stream Deck verbunden" : "Stream Deck verbunden", systemImage: "cable.connector")
                            .font(.subheadline.weight(.semibold))
                        Spacer()
                        Circle().fill(StreamDeckSession.instance.devices.isEmpty ? .orange : .green).frame(width: 9, height: 9)
                    }
                    .padding().background(.white.opacity(0.07), in: RoundedRectangle(cornerRadius: 14))
                    Text("DEIN TASTENLAYOUT").font(.caption.weight(.bold)).tracking(2).foregroundStyle(.white.opacity(0.55))
                    LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 10), count: 3), spacing: 10) {
                        ForEach(0..<6, id: \.self) { i in
                            VStack(spacing: 8) {
                                Image(systemName: ["mic.slash.fill","bubble.left.fill","lightbulb.fill","eye.fill","timer","rectangle.3.group.fill"][i]).font(.title2).foregroundStyle(.cyan)
                                Text(["MIC MUTE","TWITCH CHAT","HUE","ZUSCHAUER","STREAM TIMER","SZENEN"][i]).font(.caption2.weight(.bold)).multilineTextAlignment(.center)
                            }
                            .frame(maxWidth: .infinity).frame(height: 92)
                            .background(Color(red: 0.04, green: 0.10, blue: 0.21), in: RoundedRectangle(cornerRadius: 12))
                            .overlay(RoundedRectangle(cornerRadius: 12).stroke(.cyan.opacity(0.35), lineWidth: 1))
                        }
                    }
                    VStack(alignment: .leading, spacing: 12) {
                        Text("STATUS").font(.caption.weight(.bold)).tracking(2).foregroundStyle(.white.opacity(0.55))
                        HStack { Text("Mikrofon"); Spacer(); Text(state.muted ? "Stumm" : "Aktiv").foregroundStyle(state.muted ? .red : .green) }
                        HStack { Text("Aktuelle Szene"); Spacer(); Text(state.selectedScene).foregroundStyle(.cyan) }
                        HStack { Text("Stream-Timer"); Spacer(); Text(timerText).monospacedDigit().foregroundStyle(.cyan) }
                        Button(state.streamStartedAt == nil ? "Stream-Timer starten" : "Stream-Timer zurücksetzen") {
                            state.streamStartedAt = state.streamStartedAt == nil ? Date() : nil
                        }
                        .buttonStyle(.borderedProminent).tint(.blue)
                    }
                    .padding().background(.white.opacity(0.07), in: RoundedRectangle(cornerRadius: 14))
                    Text("Die App zeigt zunächst Layout und Tastenstatus. Twitch-, Hue- und Szenen-Aktionen benötigen noch die Verbindung der jeweiligen Dienste. Der Mikrofonknopf ändert aktuell nur den App-Status und schaltet noch nicht den Focusrite-Audio-Weg stumm.")
                        .font(.footnote).foregroundStyle(.white.opacity(0.55)).multilineTextAlignment(.center)
                }.padding()
            }
        }
        .onReceive(ticker) { now = $0 }
    }

    private var timerText: String {
        guard let start = state.streamStartedAt else { return "Nicht gestartet" }
        let seconds = max(0, Int(now.timeIntervalSince(start)))
        return String(format: "%02d:%02d:%02d", seconds / 3600, (seconds / 60) % 60, seconds % 60)
    }
}
