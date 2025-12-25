import Foundation
import Combine

enum AppLanguage: String, CaseIterable, Identifiable {
    case english = "en"
    case french = "fr"
    case german = "de"
    
    var id: String { self.rawValue }
    
    var name: String {
        switch self {
        case .english: return "English"
        case .french: return "French"
        case .german: return "German"
        }
    }
    
    var flag: String {
        switch self {
        case .english: return "🇬🇧"
        case .french: return "🇫🇷"
        case .german: return "🇩🇪"
        }
    }
}

class LocalizationManager: ObservableObject {
    @Published var currentLanguage: AppLanguage = .english
    
    static let shared = LocalizationManager()
}

extension String {
    func localized(_ lang: AppLanguage) -> String {
        // Since we are doing only UI and mock, we can use a simple dict for now
        // or just return the string if we want to show it works.
        // In a real app, this would use NSLocalizedString with a bundle based on language.
        return LocalizationMock.translations[lang]?[self] ?? self
    }
}

struct LocalizationMock {
    static let translations: [AppLanguage: [String: String]] = [
        .english: [
            "welcome_title": "Welcome to Bellaria Device \nManagement",
            "welcome_subtitle": "Track, manage, and maintain your Bellaria devices",
            "login_email": "Login With Email",
            "scan_qr": "Scan Device QR To Begin",
            "choose_role": "Choose Your Role",
            "continue": "Continue",
            "sign_in": "Sign In Your Account",
            "sign_up": "Sign Up Your Account"
        ],
        .french: [
            "welcome_title": "Bienvenue chez Bellaria Gestion d'Appareils",
            "welcome_subtitle": "Suivez, gérez et entretenez vos appareils Bellaria",
            "login_email": "Connexion par Email",
            "scan_qr": "Scanner QR pour commencer",
            "choose_role": "Choisissez votre rôle",
            "continue": "Continuer",
            "sign_in": "Connectez-vous à votre compte",
            "sign_up": "Créer un compte"
        ],
        .german: [
            "welcome_title": "Willkommen bei Bellaria Geräteverwaltung",
            "welcome_subtitle": "Verfolgen, verwalten und warten Sie Ihre Bellaria-Geräte",
            "login_email": "Anmelden mit E-Mail",
            "scan_qr": "QR-Code scannen, um zu beginnen",
            "choose_role": "Wähle deine Rolle",
            "continue": "Fortfahren",
            "sign_in": "In Ihrem Konto anmelden",
            "sign_up": "Konto erstellen"
        ]
    ]
}
