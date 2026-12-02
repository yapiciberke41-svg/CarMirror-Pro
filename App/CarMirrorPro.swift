import SwiftUI
import ReplayKit
import AVFoundation

@main
struct CarMirrorPro: App {
    var body: some Scene { WindowGroup { ContentView() } }
}

struct ContentView: View {
    @State private var status = "Hazır"
    @State private var recording = false
    var body: some View {
        VStack(spacing: 24) {
            Image(systemName: "car.front.waves.up").font(.system(size: 64))
            Text("CarMirror Pro").font(.largeTitle.bold())
            Text(status)
            Button(recording ? "Yakalamayı durdur" : "Ekran yakalamayı test et") {
                let recorder = RPScreenRecorder.shared()
                if recording {
                    recorder.stopCapture { error in
                        DispatchQueue.main.async {
                            recording = false
                            status = error?.localizedDescription ?? "Yakalama durdu"
                        }
                    }
                } else {
                    recorder.startCapture(handler: { _, type, error in
                        if type == .video && error == nil {
                            DispatchQueue.main.async {
                                if recording { status = "Video kareleri alınıyor" }
                            }
                        }
                    }, completionHandler: { error in
                        DispatchQueue.main.async {
                            recording = error == nil
                            status = error?.localizedDescription ?? "Yakalama başladı"
                        }
                    })
                }
            }.buttonStyle(.borderedProminent)
            ExternalDisplayProbe()
            Text("Bu prototip yalnızca ekran yakalamayı test eder. CarPlay aktarımı henüz uygulanmadı.").font(.footnote).multilineTextAlignment(.center)
        }.padding()
    }
}
