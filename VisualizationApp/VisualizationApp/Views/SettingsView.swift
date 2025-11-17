//
//  SettingsView.swift
//  VisualizationApp
//
//  Settings and preferences view
//

import SwiftUI

struct SettingsView: View {
    @EnvironmentObject var progressManager: ProgressManager
    @AppStorage("notificationsEnabled") private var notificationsEnabled = true
    @AppStorage("dailyReminderTime") private var dailyReminderTime = Date()
    @AppStorage("ambientSoundEnabled") private var ambientSoundEnabled = true
    @AppStorage("ambientSoundVolume") private var ambientSoundVolume = 0.5
    @State private var showingResetAlert = false

    var body: some View {
        NavigationView {
            Form {
                // Notifications section
                Section(header: Text("Notifications")) {
                    Toggle("Activer les notifications", isOn: $notificationsEnabled)

                    if notificationsEnabled {
                        DatePicker(
                            "Rappel quotidien",
                            selection: $dailyReminderTime,
                            displayedComponents: .hourAndMinute
                        )
                    }
                }

                // Audio section
                Section(header: Text("Audio")) {
                    Toggle("Son d'ambiance", isOn: $ambientSoundEnabled)

                    if ambientSoundEnabled {
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Volume")
                                .font(.subheadline)

                            Slider(value: $ambientSoundVolume, in: 0...1, step: 0.1)

                            HStack {
                                Image(systemName: "speaker.fill")
                                    .font(.caption)
                                    .foregroundColor(.secondary)

                                Spacer()

                                Image(systemName: "speaker.wave.3.fill")
                                    .font(.caption)
                                    .foregroundColor(.secondary)
                            }
                        }
                    }
                }

                // Data section
                Section(header: Text("Données")) {
                    HStack {
                        Text("Sessions totales")
                        Spacer()
                        Text("\(progressManager.stats.totalSessions)")
                            .foregroundColor(.secondary)
                    }

                    HStack {
                        Text("Minutes totales")
                        Spacer()
                        Text("\(progressManager.stats.totalMinutes)")
                            .foregroundColor(.secondary)
                    }

                    Button(role: .destructive, action: { showingResetAlert = true }) {
                        Text("Réinitialiser les données")
                    }
                }

                // About section
                Section(header: Text("À propos")) {
                    HStack {
                        Text("Version")
                        Spacer()
                        Text("1.0.0")
                            .foregroundColor(.secondary)
                    }

                    Link(destination: URL(string: "https://example.com/privacy")!) {
                        HStack {
                            Text("Politique de confidentialité")
                            Spacer()
                            Image(systemName: "arrow.up.right.square")
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                    }

                    Link(destination: URL(string: "https://example.com/terms")!) {
                        HStack {
                            Text("Conditions d'utilisation")
                            Spacer()
                            Image(systemName: "arrow.up.right.square")
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                    }
                }

                // Help section
                Section(header: Text("Aide")) {
                    NavigationLink(destination: GuideView()) {
                        HStack {
                            Image(systemName: "book")
                            Text("Guide de visualisation")
                        }
                    }

                    NavigationLink(destination: TipsView()) {
                        HStack {
                            Image(systemName: "lightbulb")
                            Text("Conseils pour débutants")
                        }
                    }
                }
            }
            .navigationTitle("Paramètres")
            .alert("Réinitialiser les données", isPresented: $showingResetAlert) {
                Button("Annuler", role: .cancel) {}
                Button("Réinitialiser", role: .destructive) {
                    resetAllData()
                }
            } message: {
                Text("Cette action supprimera toutes vos sessions et statistiques. Cette action est irréversible.")
            }
        }
    }

    func resetAllData() {
        progressManager.sessions.removeAll()
        progressManager.stats = UserStats()
        // Save the reset state
        UserDefaults.standard.removeObject(forKey: "visualization_sessions")
        UserDefaults.standard.removeObject(forKey: "visualization_stats")
    }
}

struct GuideView: View {
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                Text("Guide de Visualisation")
                    .font(.title)
                    .fontWeight(.bold)

                GuideSection(
                    title: "Qu'est-ce que la visualisation ?",
                    content: "La visualisation est une technique mentale qui consiste à créer des images mentales détaillées pour atteindre différents objectifs : relaxation, concentration, guérison ou réalisation de buts."
                )

                GuideSection(
                    title: "Comment pratiquer ?",
                    content: """
                    1. Trouvez un endroit calme
                    2. Installez-vous confortablement
                    3. Fermez les yeux
                    4. Respirez profondément
                    5. Suivez les instructions guidées
                    6. Laissez les images se former naturellement
                    """
                )

                GuideSection(
                    title: "Conseils pour réussir",
                    content: """
                    • Pratiquez régulièrement (idéalement chaque jour)
                    • Soyez patient avec vous-même
                    • Ne forcez pas les images
                    • Utilisez tous vos sens
                    • Terminez en douceur
                    """
                )

                GuideSection(
                    title: "Bienfaits attendus",
                    content: """
                    • Réduction du stress et de l'anxiété
                    • Amélioration de la concentration
                    • Meilleur sommeil
                    • Créativité accrue
                    • Atteinte des objectifs
                    • Bien-être général
                    """
                )
            }
            .padding()
        }
        .background(Color(.systemGroupedBackground))
    }
}

struct GuideSection: View {
    let title: String
    let content: String

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(title)
                .font(.headline)

            Text(content)
                .font(.body)
                .foregroundColor(.secondary)
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color(.systemBackground))
        .cornerRadius(12)
    }
}

struct TipsView: View {
    let tips = [
        Tip(
            icon: "clock",
            title: "Choisissez le bon moment",
            description: "Le matin au réveil ou le soir avant de dormir sont des moments idéaux pour pratiquer la visualisation."
        ),
        Tip(
            icon: "leaf",
            title: "Créez un environnement propice",
            description: "Assurez-vous d'être dans un endroit calme, confortable et sans distractions."
        ),
        Tip(
            icon: "figure.mind.and.body",
            title: "Adoptez une posture confortable",
            description: "Assis ou allongé, trouvez une position qui vous permet de vous détendre tout en restant éveillé."
        ),
        Tip(
            icon: "waveform.path",
            title: "Respirez consciemment",
            description: "Commencez toujours par quelques respirations profondes pour vous centrer."
        ),
        Tip(
            icon: "eye",
            title: "Soyez patient",
            description: "La visualisation s'améliore avec la pratique. Ne vous découragez pas si les images ne sont pas claires au début."
        ),
        Tip(
            icon: "calendar",
            title: "Pratiquez régulièrement",
            description: "La constance est la clé. Même 5 minutes par jour valent mieux qu'une longue session occasionnelle."
        )
    ]

    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                ForEach(tips) { tip in
                    TipCard(tip: tip)
                }
            }
            .padding()
        }
        .background(Color(.systemGroupedBackground))
        .navigationTitle("Conseils")
        .navigationBarTitleDisplayMode(.inline)
    }
}

struct Tip: Identifiable {
    let id = UUID()
    let icon: String
    let title: String
    let description: String
}

struct TipCard: View {
    let tip: Tip

    var body: some View {
        HStack(alignment: .top, spacing: 16) {
            Image(systemName: tip.icon)
                .font(.title2)
                .foregroundColor(.purple)
                .frame(width: 40)

            VStack(alignment: .leading, spacing: 8) {
                Text(tip.title)
                    .font(.headline)

                Text(tip.description)
                    .font(.body)
                    .foregroundColor(.secondary)
            }
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color(.systemBackground))
        .cornerRadius(12)
        .shadow(color: Color.black.opacity(0.05), radius: 5)
    }
}

#Preview {
    SettingsView()
        .environmentObject(ProgressManager())
}
