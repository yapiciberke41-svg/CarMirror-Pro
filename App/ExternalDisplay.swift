import SwiftUI
import UIKit
import AVFoundation
import AVKit

struct ExternalDisplayProbe: View {
    @State private var report = ""
    var body: some View {
        VStack(spacing: 12) {
            Text("Araç ekranı tanılama").font(.headline)
            Text(report).font(.footnote).monospaced()
            Button("Bağlantıyı kontrol et", action: refresh)
            AVRoutePicker()
                .frame(width: 44, height: 44)
        }
        .onAppear(perform: refresh)
    }
    private func refresh() {
        let roles = UIApplication.shared.connectedScenes.map { $0.session.role.rawValue }.sorted()
        let outputs = AVAudioSession.sharedInstance().currentRoute.outputs.map { $0.portType.rawValue }
        report = "Sahneler: " + roles.joined(separator: ", ") + "\nSes çıkışları: " + outputs.joined(separator: ", ")
    }
}

struct AVRoutePicker: UIViewRepresentable {
    func makeUIView(context: Context) -> AVRoutePickerView { AVRoutePickerView() }
    func updateUIView(_ uiView: AVRoutePickerView, context: Context) {}
}
