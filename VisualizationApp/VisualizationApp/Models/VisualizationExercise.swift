//
//  VisualizationExercise.swift
//  VisualizationApp
//
//  Model representing a visualization exercise
//

import Foundation

struct VisualizationExercise: Identifiable, Codable {
    let id: UUID
    let title: String
    let description: String
    let duration: TimeInterval // in seconds
    let difficulty: Difficulty
    let category: Category
    let instructions: [String]
    let benefits: [String]

    enum Difficulty: String, Codable, CaseIterable {
        case beginner = "Débutant"
        case intermediate = "Intermédiaire"
        case advanced = "Avancé"
    }

    enum Category: String, Codable, CaseIterable {
        case relaxation = "Relaxation"
        case focus = "Concentration"
        case creativity = "Créativité"
        case healing = "Guérison"
        case goals = "Objectifs"
        case memory = "Mémoire"
    }

    init(id: UUID = UUID(),
         title: String,
         description: String,
         duration: TimeInterval,
         difficulty: Difficulty,
         category: Category,
         instructions: [String],
         benefits: [String]) {
        self.id = id
        self.title = title
        self.description = description
        self.duration = duration
        self.difficulty = difficulty
        self.category = category
        self.instructions = instructions
        self.benefits = benefits
    }
}

// Sample exercises data
extension VisualizationExercise {
    static let sampleExercises: [VisualizationExercise] = [
        VisualizationExercise(
            title: "La Plage Tranquille",
            description: "Visualisez-vous sur une plage paisible pour vous détendre profondément",
            duration: 300, // 5 minutes
            difficulty: .beginner,
            category: .relaxation,
            instructions: [
                "Installez-vous confortablement et fermez les yeux",
                "Imaginez une plage magnifique avec du sable doré",
                "Écoutez le son des vagues qui vont et viennent",
                "Sentez la chaleur du soleil sur votre peau",
                "Respirez l'air marin frais et pur",
                "Laissez toutes vos tensions s'évaporer"
            ],
            benefits: [
                "Réduction du stress",
                "Relaxation profonde",
                "Amélioration du sommeil"
            ]
        ),
        VisualizationExercise(
            title: "La Sphère de Lumière",
            description: "Créez une sphère de lumière protectrice pour augmenter votre concentration",
            duration: 420, // 7 minutes
            difficulty: .intermediate,
            category: .focus,
            instructions: [
                "Asseyez-vous en position confortable",
                "Imaginez une petite sphère de lumière dorée devant vous",
                "Visualisez cette sphère qui grandit lentement",
                "Voyez-la vous entourer complètement",
                "Sentez sa chaleur apaisante et protectrice",
                "Concentrez-vous sur cette lumière pendant quelques minutes"
            ],
            benefits: [
                "Amélioration de la concentration",
                "Protection énergétique",
                "Clarté mentale"
            ]
        ),
        VisualizationExercise(
            title: "Le Jardin Créatif",
            description: "Explorez un jardin imaginaire pour stimuler votre créativité",
            duration: 600, // 10 minutes
            difficulty: .intermediate,
            category: .creativity,
            instructions: [
                "Fermez les yeux et respirez profondément",
                "Imaginez une porte dans un mur de pierre",
                "Ouvrez cette porte et entrez dans un jardin magnifique",
                "Explorez librement cet espace créatif",
                "Observez les couleurs, les formes, les parfums",
                "Laissez votre imagination créer de nouveaux éléments",
                "Notez mentalement vos découvertes créatives"
            ],
            benefits: [
                "Stimulation de la créativité",
                "Déblocage de l'imagination",
                "Inspiration pour projets créatifs"
            ]
        ),
        VisualizationExercise(
            title: "Le Rayon de Guérison",
            description: "Utilisez la lumière curative pour favoriser le bien-être physique",
            duration: 480, // 8 minutes
            difficulty: .beginner,
            category: .healing,
            instructions: [
                "Allongez-vous confortablement",
                "Imaginez un rayon de lumière blanche et dorée",
                "Visualisez ce rayon entrant par le sommet de votre tête",
                "Laissez-le parcourir tout votre corps lentement",
                "Sentez-le dissoudre tensions et inconforts",
                "Respirez profondément en accueillant cette énergie"
            ],
            benefits: [
                "Réduction des tensions physiques",
                "Promotion du bien-être",
                "Renforcement du système immunitaire"
            ]
        ),
        VisualizationExercise(
            title: "Vision de Réussite",
            description: "Visualisez vos objectifs atteints pour programmer votre succès",
            duration: 540, // 9 minutes
            difficulty: .advanced,
            category: .goals,
            instructions: [
                "Choisissez un objectif important pour vous",
                "Visualisez-vous ayant déjà atteint cet objectif",
                "Voyez tous les détails : où êtes-vous, que faites-vous",
                "Ressentez les émotions de cette réussite",
                "Observez comment les autres réagissent à votre succès",
                "Ancrez cette vision dans votre esprit",
                "Remerciez l'univers pour cette réalisation"
            ],
            benefits: [
                "Clarification des objectifs",
                "Motivation accrue",
                "Programmation du succès"
            ]
        ),
        VisualizationExercise(
            title: "Le Palais de Mémoire",
            description: "Créez un palais mental pour améliorer votre mémoire",
            duration: 720, // 12 minutes
            difficulty: .advanced,
            category: .memory,
            instructions: [
                "Imaginez un lieu familier (votre maison, un lieu d'enfance)",
                "Visualisez chaque pièce avec précision",
                "Placez des objets symboliques dans chaque pièce",
                "Associez chaque objet à une information à mémoriser",
                "Parcourez mentalement ce palais",
                "Renforcez les connexions entre lieux et informations",
                "Pratiquez le rappel en visitant mentalement chaque pièce"
            ],
            benefits: [
                "Amélioration de la mémoire",
                "Technique de mémorisation puissante",
                "Développement des capacités mentales"
            ]
        ),
        VisualizationExercise(
            title: "La Montagne Intérieure",
            description: "Trouvez force et stabilité en visualisant une montagne",
            duration: 360, // 6 minutes
            difficulty: .beginner,
            category: .focus,
            instructions: [
                "Asseyez-vous avec le dos droit",
                "Imaginez une montagne majestueuse",
                "Visualisez-vous devenant cette montagne",
                "Sentez votre stabilité et votre force",
                "Les pensées passent comme des nuages",
                "Vous restez solide et immuable"
            ],
            benefits: [
                "Force mentale",
                "Stabilité émotionnelle",
                "Ancrage et centrage"
            ]
        ),
        VisualizationExercise(
            title: "L'Eau Purificatrice",
            description: "Purifiez votre esprit avec une cascade de lumière liquide",
            duration: 300, // 5 minutes
            difficulty: .beginner,
            category: .relaxation,
            instructions: [
                "Fermez les yeux et respirez calmement",
                "Imaginez une cascade de lumière liquide blanche",
                "Visualisez-vous sous cette cascade",
                "Sentez cette eau lumineuse laver toutes vos tensions",
                "Voyez les énergies négatives s'écouler",
                "Émergez purifié et rafraîchi"
            ],
            benefits: [
                "Purification mentale",
                "Libération émotionnelle",
                "Renouveau énergétique"
            ]
        )
    ]
}
