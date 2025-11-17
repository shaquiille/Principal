//
//  ExercisePlayerView.swift
//  VisualizationApp
//
//  Player view for guided visualization exercises with timer
//

import SwiftUI
import AVFoundation

struct ExercisePlayerView: View {
    let exercise: VisualizationExercise
    @Binding var isPresented: Bool
    @EnvironmentObject var progressManager: ProgressManager

    @State private var currentStep = 0
    @State private var timeRemaining: TimeInterval
    @State private var isPlaying = false
    @State private var isPaused = false
    @State private var timer: Timer?
    @State private var showCompletionSheet = false
    @State private var rating: Int?
    @State private var sessionStartTime = Date()

    // Audio
    @State private var audioPlayer: AVAudioPlayer?

    init(exercise: VisualizationExercise, isPresented: Binding<Bool>) {
        self.exercise = exercise
        self._isPresented = isPresented
        self._timeRemaining = State(initialValue: exercise.duration)
    }

    var progress: Double {
        1.0 - (timeRemaining / exercise.duration)
    }

    var timePerStep: TimeInterval {
        exercise.duration / Double(exercise.instructions.count)
    }

    var body: some View {
        ZStack {
            // Background gradient
            LinearGradient(
                gradient: Gradient(colors: [Color.purple.opacity(0.6), Color.blue.opacity(0.4)]),
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            VStack(spacing: 0) {
                // Header
                HStack {
                    Button(action: { isPresented = false }) {
                        Image(systemName: "xmark")
                            .font(.title2)
                            .foregroundColor(.white)
                            .padding()
                    }

                    Spacer()

                    Text(exercise.title)
                        .font(.headline)
                        .foregroundColor(.white)

                    Spacer()

                    Button(action: togglePause) {
                        Image(systemName: isPaused ? "play.fill" : "pause.fill")
                            .font(.title2)
                            .foregroundColor(.white)
                            .padding()
                    }
                    .opacity(isPlaying ? 1 : 0)
                }
                .padding(.horizontal)

                Spacer()

                // Main content
                VStack(spacing: 40) {
                    // Progress circle
                    ZStack {
                        Circle()
                            .stroke(Color.white.opacity(0.3), lineWidth: 8)
                            .frame(width: 200, height: 200)

                        Circle()
                            .trim(from: 0, to: progress)
                            .stroke(Color.white, style: StrokeStyle(lineWidth: 8, lineCap: .round))
                            .frame(width: 200, height: 200)
                            .rotationEffect(.degrees(-90))
                            .animation(.linear(duration: 0.5), value: progress)

                        VStack(spacing: 8) {
                            Text(timeString(from: timeRemaining))
                                .font(.system(size: 48, weight: .light, design: .rounded))
                                .foregroundColor(.white)

                            Text("restant")
                                .font(.subheadline)
                                .foregroundColor(.white.opacity(0.8))
                        }
                    }

                    // Current instruction
                    if isPlaying {
                        VStack(spacing: 16) {
                            Text("Étape \(currentStep + 1) / \(exercise.instructions.count)")
                                .font(.caption)
                                .foregroundColor(.white.opacity(0.8))
                                .textCase(.uppercase)
                                .tracking(2)

                            Text(exercise.instructions[currentStep])
                                .font(.title3)
                                .fontWeight(.medium)
                                .foregroundColor(.white)
                                .multilineTextAlignment(.center)
                                .padding(.horizontal, 32)
                                .frame(minHeight: 100)
                        }
                        .transition(.opacity)
                    } else {
                        VStack(spacing: 16) {
                            Image(systemName: "brain.head.profile")
                                .font(.system(size: 60))
                                .foregroundColor(.white.opacity(0.8))

                            Text("Prêt à commencer ?")
                                .font(.title2)
                                .fontWeight(.semibold)
                                .foregroundColor(.white)

                            Text("Installez-vous confortablement dans un endroit calme")
                                .font(.body)
                                .foregroundColor(.white.opacity(0.8))
                                .multilineTextAlignment(.center)
                                .padding(.horizontal, 32)
                        }
                    }
                }

                Spacer()

                // Control buttons
                HStack(spacing: 20) {
                    if !isPlaying {
                        Button(action: startExercise) {
                            HStack {
                                Image(systemName: "play.fill")
                                Text("Commencer")
                                    .fontWeight(.semibold)
                            }
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.white)
                            .foregroundColor(.purple)
                            .cornerRadius(12)
                        }
                    } else {
                        Button(action: skipToNextStep) {
                            HStack {
                                Image(systemName: "forward.fill")
                                Text("Étape suivante")
                            }
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.white.opacity(0.2))
                            .foregroundColor(.white)
                            .cornerRadius(12)
                        }
                        .disabled(currentStep >= exercise.instructions.count - 1)
                        .opacity(currentStep >= exercise.instructions.count - 1 ? 0.5 : 1)
                    }
                }
                .padding(.horizontal, 32)
                .padding(.bottom, 40)
            }
        }
        .sheet(isPresented: $showCompletionSheet) {
            CompletionView(
                exercise: exercise,
                rating: $rating,
                onComplete: completeSession
            )
        }
    }

    func startExercise() {
        isPlaying = true
        sessionStartTime = Date()
        startTimer()
        playAmbientSound()
    }

    func startTimer() {
        timer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { _ in
            if !isPaused {
                timeRemaining -= 1

                // Auto-advance steps
                let elapsedTime = exercise.duration - timeRemaining
                let expectedStep = Int(elapsedTime / timePerStep)

                if expectedStep > currentStep && expectedStep < exercise.instructions.count {
                    withAnimation {
                        currentStep = expectedStep
                    }
                }

                if timeRemaining <= 0 {
                    finishExercise()
                }
            }
        }
    }

    func togglePause() {
        isPaused.toggle()
        if isPaused {
            audioPlayer?.pause()
        } else {
            audioPlayer?.play()
        }
    }

    func skipToNextStep() {
        if currentStep < exercise.instructions.count - 1 {
            withAnimation {
                currentStep += 1
            }
        }
    }

    func finishExercise() {
        timer?.invalidate()
        timer = nil
        audioPlayer?.stop()
        showCompletionSheet = true
    }

    func completeSession() {
        let actualDuration = Date().timeIntervalSince(sessionStartTime)
        progressManager.completeExercise(exercise, duration: actualDuration, rating: rating)
        isPresented = false
    }

    func playAmbientSound() {
        // In a real app, you would load an ambient sound file here
        // For now, this is a placeholder for the audio functionality
    }

    func timeString(from timeInterval: TimeInterval) -> String {
        let minutes = Int(timeInterval) / 60
        let seconds = Int(timeInterval) % 60
        return String(format: "%02d:%02d", minutes, seconds)
    }
}

struct CompletionView: View {
    let exercise: VisualizationExercise
    @Binding var rating: Int?
    let onComplete: () -> Void

    var body: some View {
        VStack(spacing: 32) {
            Spacer()

            Image(systemName: "checkmark.circle.fill")
                .font(.system(size: 80))
                .foregroundColor(.green)

            VStack(spacing: 12) {
                Text("Exercice terminé !")
                    .font(.title)
                    .fontWeight(.bold)

                Text("Félicitations pour avoir complété cet exercice de visualisation")
                    .font(.body)
                    .foregroundColor(.secondary)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal)
            }

            VStack(spacing: 16) {
                Text("Comment vous sentez-vous ?")
                    .font(.headline)

                HStack(spacing: 16) {
                    ForEach(1...5, id: \.self) { star in
                        Button(action: { rating = star }) {
                            Image(systemName: rating ?? 0 >= star ? "star.fill" : "star")
                                .font(.title)
                                .foregroundColor(rating ?? 0 >= star ? .yellow : .gray)
                        }
                    }
                }
            }

            Spacer()

            Button(action: onComplete) {
                Text("Terminer")
                    .fontWeight(.semibold)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.purple)
                    .foregroundColor(.white)
                    .cornerRadius(12)
            }
            .padding(.horizontal, 32)
            .padding(.bottom, 40)
        }
    }
}

#Preview {
    ExercisePlayerView(
        exercise: VisualizationExercise.sampleExercises[0],
        isPresented: .constant(true)
    )
    .environmentObject(ProgressManager())
}
