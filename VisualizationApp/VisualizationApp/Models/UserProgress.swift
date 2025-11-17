//
//  UserProgress.swift
//  VisualizationApp
//
//  Model for tracking user progress and exercise completion
//

import Foundation

struct ExerciseSession: Identifiable, Codable {
    let id: UUID
    let exerciseId: UUID
    let completedAt: Date
    let duration: TimeInterval
    let rating: Int? // 1-5 stars

    init(id: UUID = UUID(),
         exerciseId: UUID,
         completedAt: Date = Date(),
         duration: TimeInterval,
         rating: Int? = nil) {
        self.id = id
        self.exerciseId = exerciseId
        self.completedAt = completedAt
        self.duration = duration
        self.rating = rating
    }
}

struct UserStats: Codable {
    var totalSessions: Int
    var totalMinutes: Int
    var currentStreak: Int
    var longestStreak: Int
    var favoriteCategory: VisualizationExercise.Category?
    var completedExercises: Set<UUID>

    init() {
        self.totalSessions = 0
        self.totalMinutes = 0
        self.currentStreak = 0
        self.longestStreak = 0
        self.favoriteCategory = nil
        self.completedExercises = []
    }
}

class ProgressManager: ObservableObject {
    @Published var sessions: [ExerciseSession] = []
    @Published var stats: UserStats = UserStats()

    private let sessionsKey = "visualization_sessions"
    private let statsKey = "visualization_stats"

    init() {
        loadProgress()
    }

    func completeExercise(_ exercise: VisualizationExercise, duration: TimeInterval, rating: Int? = nil) {
        let session = ExerciseSession(
            exerciseId: exercise.id,
            duration: duration,
            rating: rating
        )

        sessions.append(session)
        updateStats(with: exercise, duration: duration)
        saveProgress()
    }

    private func updateStats(with exercise: VisualizationExercise, duration: TimeInterval) {
        stats.totalSessions += 1
        stats.totalMinutes += Int(duration / 60)
        stats.completedExercises.insert(exercise.id)

        // Update streak
        updateStreak()

        // Update favorite category
        updateFavoriteCategory()
    }

    private func updateStreak() {
        let calendar = Calendar.current
        let today = calendar.startOfDay(for: Date())

        let recentSessions = sessions.sorted { $0.completedAt > $1.completedAt }

        var streak = 0
        var checkDate = today

        for session in recentSessions {
            let sessionDate = calendar.startOfDay(for: session.completedAt)

            if sessionDate == checkDate {
                if streak == 0 || sessionDate == calendar.date(byAdding: .day, value: -streak, to: today) {
                    streak += 1
                    checkDate = calendar.date(byAdding: .day, value: -1, to: checkDate)!
                }
            }
        }

        stats.currentStreak = streak
        if streak > stats.longestStreak {
            stats.longestStreak = streak
        }
    }

    private func updateFavoriteCategory() {
        var categoryCount: [VisualizationExercise.Category: Int] = [:]

        for session in sessions {
            if let exercise = VisualizationExercise.sampleExercises.first(where: { $0.id == session.exerciseId }) {
                categoryCount[exercise.category, default: 0] += 1
            }
        }

        stats.favoriteCategory = categoryCount.max(by: { $0.value < $1.value })?.key
    }

    func getSessionsForExercise(_ exerciseId: UUID) -> [ExerciseSession] {
        sessions.filter { $0.exerciseId == exerciseId }
    }

    func hasCompletedExercise(_ exerciseId: UUID) -> Bool {
        stats.completedExercises.contains(exerciseId)
    }

    private func saveProgress() {
        if let sessionsData = try? JSONEncoder().encode(sessions) {
            UserDefaults.standard.set(sessionsData, forKey: sessionsKey)
        }

        if let statsData = try? JSONEncoder().encode(stats) {
            UserDefaults.standard.set(statsData, forKey: statsKey)
        }
    }

    private func loadProgress() {
        if let sessionsData = UserDefaults.standard.data(forKey: sessionsKey),
           let decodedSessions = try? JSONDecoder().decode([ExerciseSession].self, from: sessionsData) {
            sessions = decodedSessions
        }

        if let statsData = UserDefaults.standard.data(forKey: statsKey),
           let decodedStats = try? JSONDecoder().decode(UserStats.self, from: statsData) {
            stats = decodedStats
        }
    }
}
