//
//  ProgressView.swift
//  VisualizationApp
//
//  View displaying user progress and statistics
//

import SwiftUI

struct ProgressView: View {
    @EnvironmentObject var progressManager: ProgressManager

    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 20) {
                    // Stats cards
                    LazyVGrid(columns: [
                        GridItem(.flexible()),
                        GridItem(.flexible())
                    ], spacing: 16) {
                        StatCard(
                            title: "Sessions",
                            value: "\(progressManager.stats.totalSessions)",
                            icon: "brain.head.profile",
                            color: .purple
                        )

                        StatCard(
                            title: "Minutes",
                            value: "\(progressManager.stats.totalMinutes)",
                            icon: "clock",
                            color: .blue
                        )

                        StatCard(
                            title: "Série actuelle",
                            value: "\(progressManager.stats.currentStreak)",
                            icon: "flame.fill",
                            color: .orange
                        )

                        StatCard(
                            title: "Record",
                            value: "\(progressManager.stats.longestStreak)",
                            icon: "trophy.fill",
                            color: .yellow
                        )
                    }

                    // Favorite category
                    if let favoriteCategory = progressManager.stats.favoriteCategory {
                        VStack(alignment: .leading, spacing: 12) {
                            Text("Catégorie préférée")
                                .font(.headline)

                            HStack {
                                Text(favoriteCategory.rawValue)
                                    .font(.title2)
                                    .fontWeight(.semibold)

                                Spacer()

                                Image(systemName: "heart.fill")
                                    .font(.title2)
                                    .foregroundColor(.pink)
                            }
                        }
                        .padding()
                        .background(Color(.systemBackground))
                        .cornerRadius(12)
                        .shadow(color: Color.black.opacity(0.05), radius: 5)
                    }

                    // Recent sessions
                    if !progressManager.sessions.isEmpty {
                        VStack(alignment: .leading, spacing: 16) {
                            Text("Sessions récentes")
                                .font(.headline)

                            ForEach(recentSessions) { session in
                                if let exercise = VisualizationExercise.sampleExercises.first(where: { $0.id == session.exerciseId }) {
                                    SessionRow(session: session, exercise: exercise)
                                }
                            }
                        }
                        .padding()
                        .background(Color(.systemBackground))
                        .cornerRadius(12)
                        .shadow(color: Color.black.opacity(0.05), radius: 5)
                    }

                    // Completion progress
                    VStack(alignment: .leading, spacing: 16) {
                        Text("Exercices complétés")
                            .font(.headline)

                        ProgressBar(
                            current: progressManager.stats.completedExercises.count,
                            total: VisualizationExercise.sampleExercises.count
                        )

                        Text("\(progressManager.stats.completedExercises.count) sur \(VisualizationExercise.sampleExercises.count) exercices")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                    .padding()
                    .background(Color(.systemBackground))
                    .cornerRadius(12)
                    .shadow(color: Color.black.opacity(0.05), radius: 5)

                    if progressManager.stats.totalSessions == 0 {
                        VStack(spacing: 16) {
                            Image(systemName: "figure.mind.and.body")
                                .font(.system(size: 60))
                                .foregroundColor(.purple.opacity(0.6))

                            Text("Commencez votre voyage")
                                .font(.title2)
                                .fontWeight(.semibold)

                            Text("Complétez votre premier exercice de visualisation pour commencer à suivre vos progrès")
                                .font(.body)
                                .foregroundColor(.secondary)
                                .multilineTextAlignment(.center)
                                .padding(.horizontal)
                        }
                        .padding(40)
                    }
                }
                .padding()
            }
            .background(Color(.systemGroupedBackground))
            .navigationTitle("Progrès")
        }
    }

    var recentSessions: [ExerciseSession] {
        progressManager.sessions
            .sorted { $0.completedAt > $1.completedAt }
            .prefix(5)
            .map { $0 }
    }
}

struct StatCard: View {
    let title: String
    let value: String
    let icon: String
    let color: Color

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Image(systemName: icon)
                    .font(.title2)
                    .foregroundColor(color)

                Spacer()
            }

            Text(value)
                .font(.system(size: 32, weight: .bold, design: .rounded))

            Text(title)
                .font(.subheadline)
                .foregroundColor(.secondary)
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color(.systemBackground))
        .cornerRadius(12)
        .shadow(color: Color.black.opacity(0.05), radius: 5)
    }
}

struct SessionRow: View {
    let session: ExerciseSession
    let exercise: VisualizationExercise

    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                Text(exercise.title)
                    .font(.subheadline)
                    .fontWeight(.medium)

                Text(formatDate(session.completedAt))
                    .font(.caption)
                    .foregroundColor(.secondary)
            }

            Spacer()

            if let rating = session.rating {
                HStack(spacing: 2) {
                    ForEach(1...5, id: \.self) { star in
                        Image(systemName: star <= rating ? "star.fill" : "star")
                            .font(.caption)
                            .foregroundColor(star <= rating ? .yellow : .gray)
                    }
                }
            }

            Text("\(Int(session.duration / 60))m")
                .font(.caption)
                .foregroundColor(.secondary)
                .padding(.leading, 8)
        }
        .padding(.vertical, 8)
    }

    func formatDate(_ date: Date) -> String {
        let formatter = RelativeDateTimeFormatter()
        formatter.unitsStyle = .abbreviated
        return formatter.localizedString(for: date, relativeTo: Date())
    }
}

struct ProgressBar: View {
    let current: Int
    let total: Int

    var progress: Double {
        total > 0 ? Double(current) / Double(total) : 0
    }

    var body: some View {
        GeometryReader { geometry in
            ZStack(alignment: .leading) {
                RoundedRectangle(cornerRadius: 4)
                    .fill(Color(.systemGray5))
                    .frame(height: 8)

                RoundedRectangle(cornerRadius: 4)
                    .fill(Color.purple)
                    .frame(width: geometry.size.width * progress, height: 8)
                    .animation(.easeInOut, value: progress)
            }
        }
        .frame(height: 8)
    }
}

#Preview {
    ProgressView()
        .environmentObject(ProgressManager())
}
