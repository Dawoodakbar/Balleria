import SwiftUI

enum AppStep {
    case welcome
    case roleSelection
    case login
    case signUp
    case forgotPassword
    case resetPassword
    case qrScanner
    case deviceDetected
    case roomAssignment
    case configuration
    case success
    case main
}

struct ContentView: View {
    @State private var currentStep: AppStep = .welcome
    @State private var selectedRole: UserRole? = nil
    
    var body: some View {
        ZStack {
            switch currentStep {
            case .welcome:
                WelcomeView(
                    onLogin: { currentStep = .roleSelection },
                    onScan: { currentStep = .qrScanner }
                )
            case .roleSelection:
                RoleSelectionView(
                    onContinue: { role in
                        selectedRole = role
                        currentStep = .login
                    },
                    onBack: { currentStep = .welcome }
                )
            case .login:
                LoginView(
                    onSignIn: { currentStep = .qrScanner },
                    onSignUp: { currentStep = .signUp },
                    onForgotPassword: { currentStep = .forgotPassword },
                    onBack: { currentStep = .roleSelection }
                )
            case .signUp:
                SignUpView(
                    onSignUp: { currentStep = .login },
                    onSignIn: { currentStep = .login },
                    onBack: { currentStep = .login }
                )
            case .forgotPassword:
                ForgotPasswordView(
                    onVerify: { currentStep = .resetPassword },
                    onResend: {},
                    onBack: { currentStep = .login }
                )
            case .resetPassword:
                ResetPasswordView(
                    onSave: { currentStep = .login },
                    onBack: { currentStep = .forgotPassword }
                )
            case .qrScanner:
                QRScannerView(
                    onBack: { currentStep = .welcome },
                    onDetected: { currentStep = .deviceDetected }
                )
            case .deviceDetected:
                DeviceDetectedView(
                    onContinue: { currentStep = .roomAssignment },
                    onBack: { currentStep = .qrScanner }
                )
            case .roomAssignment:
                RoomAssignmentView(
                    onContinue: { currentStep = .configuration },
                    onBack: { currentStep = .deviceDetected }
                )
            case .configuration:
                ConfigurationView(
                    onFinish: { currentStep = .success },
                    onBack: { currentStep = .roomAssignment }
                )
            case .success:
                SuccessView(onDone: { currentStep = .main })
            case .main:
                MainTabView()
            }
        }
        .animation(.default, value: currentStep)
    }
}

#Preview {
    ContentView()
}
