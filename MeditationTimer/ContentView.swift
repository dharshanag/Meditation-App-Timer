import SwiftUI
import AVFoundation

struct ContentView: View {
    @State private var silentMinutes: Double = 10
    @State private var mantraMinutes: Double = 5
    @State private var timeRemaining: Int = 0
    @State private var isTimerRunning = false
    @State private var currentPhase: MeditationPhase = .silent
    @State private var timer: Timer?
    @State private var audioPlayer: AVAudioPlayer?
    
    enum MeditationPhase {
        case silent
        case mantra
        case finished
    }
    
    var body: some View {
        VStack(spacing: 30) {
            Text("Meditation Timer")
                .font(.largeTitle)
                .fontWeight(.bold)
                .padding(.top, 40)
            
            if !isTimerRunning {
                VStack(spacing: 20) {
                    VStack(alignment: .leading, spacing: 10) {
                        Text("Silent Meditation")
                            .font(.headline)
                        HStack {
                            Slider(value: $silentMinutes, in: 1...60, step: 1)
                            Text("\(Int(silentMinutes)) min")
                                .frame(width: 60)
                                .font(.system(.body, design: .monospaced))
                        }
                    }
                    .padding(.horizontal)
                    
                    VStack(alignment: .leading, spacing: 10) {
                        Text("Mantra Meditation")
                            .font(.headline)
                        HStack {
                            Slider(value: $mantraMinutes, in: 1...60, step: 1)
                            Text("\(Int(mantraMinutes)) min")
                                .frame(width: 60)
                                .font(.system(.body, design: .monospaced))
                        }
                    }
                    .padding(.horizontal)
                }
                .padding(.vertical, 20)
            }
            
            if isTimerRunning {
                VStack(spacing: 20) {
                    Text(currentPhase == .silent ? "Silent Meditation" : "Mantra Meditation")
                        .font(.title2)
                        .fontWeight(.semibold)
                    
                    Text(timeString(from: timeRemaining))
                        .font(.system(size: 60, weight: .thin, design: .monospaced))
                        .foregroundColor(currentPhase == .silent ? .blue : .green)
                }
                .padding(.vertical, 40)
            }
            
            Spacer()
            
            Button(action: isTimerRunning ? stopTimer : startTimer) {
                Text(isTimerRunning ? "Stop" : "Start")
                    .font(.title2)
                    .fontWeight(.semibold)
                    .foregroundColor(.white)
                    .frame(width: 200, height: 60)
                    .background(isTimerRunning ? Color.red : Color.green)
                    .cornerRadius(30)
            }
            .padding(.bottom, 50)
        }
        .padding()
    }
    
    func startTimer() {
        currentPhase = .silent
        timeRemaining = Int(silentMinutes * 60)
        isTimerRunning = true
        
        timer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { _ in
            if timeRemaining > 0 {
                timeRemaining -= 1
            } else {
                if currentPhase == .silent {
                    playSound(named: "switch")
                    currentPhase = .mantra
                    timeRemaining = Int(mantraMinutes * 60)
                } else {
                    playSound(named: "done")
                    currentPhase = .finished
                    stopTimer()
                }
            }
        }
    }
    
    func stopTimer() {
        timer?.invalidate()
        timer = nil
        isTimerRunning = false
        timeRemaining = 0
    }
    
    func timeString(from seconds: Int) -> String {
        let minutes = seconds / 60
        let remainingSeconds = seconds % 60
        return String(format: "%02d:%02d", minutes, remainingSeconds)
    }
    
    func playSound(named soundName: String) {
        guard let soundURL = Bundle.main.url(forResource: soundName, withExtension: "mp3") else {
            print("Sound file not found: \(soundName).mp3")
            return
        }
        
        do {
            audioPlayer = try AVAudioPlayer(contentsOf: soundURL)
            audioPlayer?.play()
        } catch {
            print("Error playing sound: \(error.localizedDescription)")
        }
    }
}

#Preview {
    ContentView()
}