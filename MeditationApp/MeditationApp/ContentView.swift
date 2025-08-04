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
    @AppStorage("isDarkMode") private var isDarkMode = false
    @State private var silentOnly = false
    @State private var isPaused = false
    @State private var showWelcomeMessage = false
    
    enum MeditationPhase {
        case silent
        case mantra
        case finished
    }
    
    var body: some View {
        ZStack {
            Color(isDarkMode ? .black : .white)
                .ignoresSafeArea()
            
            VStack(spacing: 30) {
                HStack {
                    Text("Meditation Timer")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                    
                    Spacer()
                    
                    Button(action: { isDarkMode.toggle() }) {
                        Image(systemName: isDarkMode ? "moon.fill" : "sun.max.fill")
                            .font(.title2)
                            .foregroundColor(isDarkMode ? .yellow : .orange)
                    }
                }
                .padding(.horizontal)
                .padding(.top, 40)
            
            if !isTimerRunning {
                VStack(spacing: 20) {
                    Toggle("Silent Meditation Only", isOn: $silentOnly)
                        .padding(.horizontal)
                        .foregroundColor(isDarkMode ? .white : .black)
                    
                    VStack(alignment: .leading, spacing: 10) {
                        Text("Silent Meditation")
                            .font(.headline)
                            .foregroundColor(isDarkMode ? .white : .black)
                        HStack {
                            Slider(value: $silentMinutes, in: 1...60, step: 1)
                                .accentColor(.blue)
                            Text("\(Int(silentMinutes)) min")
                                .frame(width: 60)
                                .font(.system(.body, design: .monospaced))
                                .foregroundColor(isDarkMode ? .white : .black)
                        }
                    }
                    .padding(.horizontal)
                    
                    if !silentOnly {
                        VStack(alignment: .leading, spacing: 10) {
                            Text("Mantra Meditation")
                                .font(.headline)
                                .foregroundColor(isDarkMode ? .white : .black)
                            HStack {
                                Slider(value: $mantraMinutes, in: 1...60, step: 1)
                                    .accentColor(.green)
                                Text("\(Int(mantraMinutes)) min")
                                    .frame(width: 60)
                                    .font(.system(.body, design: .monospaced))
                                    .foregroundColor(isDarkMode ? .white : .black)
                            }
                        }
                        .padding(.horizontal)
                        .transition(.move(edge: .top).combined(with: .opacity))
                    }
                }
                .padding(.vertical, 20)
                .animation(.easeInOut, value: silentOnly)
            }
            
            if isTimerRunning {
                VStack(spacing: 20) {
                    if showWelcomeMessage {
                        Text("Happy Meditating!")
                            .font(.title)
                            .fontWeight(.semibold)
                            .foregroundColor(isDarkMode ? .white : .black)
                            .transition(.scale.combined(with: .opacity))
                    } else {
                        Text(currentPhase == .silent ? "Silent Meditation" : "Mantra Meditation")
                            .font(.title2)
                            .fontWeight(.semibold)
                            .foregroundColor(isDarkMode ? .white : .black)
                    }
                    
                    Text(timeString(from: timeRemaining))
                        .font(.system(size: 60, weight: .thin, design: .monospaced))
                        .foregroundColor(currentPhase == .silent ? .blue : .green)
                }
                .padding(.vertical, 40)
                .animation(.easeInOut(duration: 0.5), value: showWelcomeMessage)
            }
            
            Spacer()
            
            HStack(spacing: 20) {
                if isTimerRunning {
                    Button(action: pauseResumeTimer) {
                        Image(systemName: isPaused ? "play.fill" : "pause.fill")
                            .font(.title2)
                            .foregroundColor(.white)
                            .frame(width: 80, height: 60)
                            .background(Color.orange)
                            .cornerRadius(30)
                    }
                }
                
                Button(action: isTimerRunning ? stopTimer : startTimer) {
                    Text(isTimerRunning ? "Stop" : "Start")
                        .font(.title2)
                        .fontWeight(.semibold)
                        .foregroundColor(.white)
                        .frame(width: isTimerRunning ? 120 : 200, height: 60)
                        .background(isTimerRunning ? Color.red : Color.green)
                        .cornerRadius(30)
                }
            }
            .padding(.bottom, 50)
            }
            .padding()
        }
        .preferredColorScheme(isDarkMode ? .dark : .light)
    }
    
    func startTimer() {
        currentPhase = .silent
        timeRemaining = Int(silentMinutes * 60)
        isTimerRunning = true
        showWelcomeMessage = true
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
            withAnimation {
                showWelcomeMessage = false
            }
        }
        
        timer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { _ in
            if !isPaused {
                if timeRemaining > 0 {
                    timeRemaining -= 1
                } else {
                if currentPhase == .silent {
                    if silentOnly {
                        playSound(named: "done")
                        currentPhase = .finished
                        stopTimer()
                    } else {
                        playSound(named: "switch")
                        currentPhase = .mantra
                        timeRemaining = Int(mantraMinutes * 60)
                    }
                } else {
                    playSound(named: "done")
                    currentPhase = .finished
                    stopTimer()
                }
                }
            }
        }
    }
    
    func stopTimer() {
        timer?.invalidate()
        timer = nil
        isTimerRunning = false
        isPaused = false
        timeRemaining = 0
        showWelcomeMessage = false
    }
    
    func pauseResumeTimer() {
        isPaused.toggle()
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