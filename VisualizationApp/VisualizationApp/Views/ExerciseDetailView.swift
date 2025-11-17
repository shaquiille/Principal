//
//  ExerciseDetailView.swift
//  VisualizationApp
//
//  Detailed view of a visualization exercise with instructions and benefits
//

import SwiftUI

struct ExerciseDetailView: View {
    let exercise: VisualizationExercise
    @EnvironmentObject var progressManager: ProgressManager
    @State private var showingPlayer = false

    var completionCount: Int {
        progressManager.getSessionsForExercise(exercise.id).count
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                // Header
                VStack(alignment: .leading, spacing: 12) {
                    HStack {
                        Text(exercise.category.rawValue)
                            .font(.subheadline)
                            .fontWeight(.semibold)
                            .foregroundColor(.purple)
                            .padding(.horizontal, 12)
                            .padding(.vertical, 6)
                            .background(Color.purple.opacity(0.1))
                            .cornerRadius(8)

                        Spacer()

                        Text(exercise.difficulty.rawValue)
                            .font(.subheadline)
                            .fontWeight(.semibold)
                            .foregroundColor(difficultyColor)
                            .padding(.horizontal, 12)
                            .padding(.vertical, 6)
                            .background(difficultyColor.opacity(0.1))
                            .cornerRadius(8)
                    }

                    Text(exercise.title)
                        .font(.title)
                        .fontWeight(.bold)

                    Text(exercise.description)
                        .font(.body)
                        .foregroundColor(.secondary)

                    HStack(spacing: 20) {
                        Label("\(Int(exercise.duration / 60)) minutes", systemImage: "clock")
                            .font(.subheadline)
                            .foregroundColor(.secondary)

                        if completionCount > 0 {
                            Label("\(completionCount) fois complété", systemImage: "checkmark.circle")
                                .font(.subheadline)
                                .foregroundColor(.green)
                        }
                    }
                }
                .padding()
                .background(Color(.systemBackground))
                .cornerRadius(12)
                .shadow(color: Color.black.opacity(0.05), radius: 5)

                // Instructions
                VStack(alignment: .leading, spacing: 16) {
                    Text("Instructions")
                        .font(.title2)
                        .fontWeight(.bold)

                    ForEach(Array(exercise.instructions.enumerated()), id: \.offset) { index, instruction in
                        HStack(alignment: .top, spacing: 12) {
                            Text("\(index + 1)")
                                .font(.headline)
                                .foregroundColor(.white)
                                .frame(width: 28, height: 28)
                                .background(Color.purple)
                                .cornerRadius(14)

                            Text(instruction)
                                .font(.body)
                                .fixedSize(horizontal: false, vertical: true)
                        }
                    }
                }
                .padding()
                .background(Color(.systemBackground))
                .cornerRadius(12)
                .shadow(color: Color.black.opacity(0.05), radius: 5)

                // Benefits
                VStack(alignment: .leading, spacing: 16) {
                    Text("Bienfaits")
                        .font(.title2)
                        .fontWeight(.bold)

                    ForEach(exercise.benefits, id: \.self) { benefit in
                        HStack(spacing: 12) {
                            Image(systemName: "star.fill")
                                .foregroundColor(.yellow)

                            Text(benefit)
                                .font(.body)
                        }
                    }
                }
                .padding()
                .background(Color(.systemBackground))
                .cornerRadius(12)
                .shadow(color: Color.black.opacity(0.05), radius: 5)

                // Start button
                Button(action: { showingPlayer = true }) {
                    HStack {
                        Image(systemName: "play.fill")
                        Text("Commencer l'exercice")
                            .fontWeight(.semibold)
                    }
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.purple)
                    .foregroundColor(.white)
                    .cornerRadius(12)
                }
                .padding(.top, 8)
            }
            .padding()
        }
        .background(Color(.systemGroupedBackground))
        .navigationBarTitleDisplayMode(.inline)
        .fullScreenCover(isPresented: $showingPlayer) {
            ExercisePlayerView(exercise: exercise, isPresented: $showingPlayer)
        }
    }

    var difficultyColor: Color {
        switch exercise.difficulty {
        case .beginner:
            return .green
        case .intermediate:
            return .orange
        case .advanced:
            return .red
        }
    }
}

#Preview {
    NavigationView {
        ExerciseDetailView(exercise: VisualizationExercise.sampleExercises[0])
            .environmentObject(ProgressManager())
    }
}
