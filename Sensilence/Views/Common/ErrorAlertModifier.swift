import SwiftUI
import UIKit

struct ErrorAlertModifier: ViewModifier {
    @Binding var isPresented: Bool
    let errorMessage: String?

    private var supportURL: URL {
        URL(string: "https://turskyi.com/#/support")!
    }

    private var reportEmailURL: URL {
        let version = Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String ?? "1.2.9"
        let build = Bundle.main.infoDictionary?["CFBundleVersion"] as? String ?? "29"
        let systemVersion = UIDevice.current.systemVersion
        let model = UIDevice.current.model
        let songTitle = AudioPlayerService.shared.currentSong?.title ?? "None"
        let errorDetails = errorMessage ?? "Unknown error"

        let subject = "Sensilence iOS Error Report".addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? ""
        let bodyText = """
        App Version: \(version) (\(build))
        Device: \(model) (iOS \(systemVersion))
        Current Song: \(songTitle)
        Error Details: \(errorDetails)
        """
        let encodedBody = bodyText.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? ""
        return URL(string: "mailto:dmytro@turskyi.com?subject=\(subject)&body=\(encodedBody)")!
    }

    func body(content: Content) -> some View {
        content
            .alert(Text(verbatim: LanguageManager.shared.errorTitle), isPresented: $isPresented) {
                Button {
                    UIApplication.shared.open(supportURL)
                } label: {
                    Text(verbatim: LanguageManager.shared.supportButton)
                }
                Button {
                    UIApplication.shared.open(reportEmailURL)
                } label: {
                    Text(verbatim: LanguageManager.shared.reportDeveloperButton)
                }
                Button(role: .cancel) {
                } label: {
                    Text(verbatim: "OK")
                }
            } message: {
                Text(verbatim: errorMessage ?? LanguageManager.shared.unexpectedError)
            }
    }
}

extension View {
    func errorAlert(isPresented: Binding<Bool>, message: String?) -> some View {
        self.modifier(ErrorAlertModifier(isPresented: isPresented, errorMessage: message))
    }
}
