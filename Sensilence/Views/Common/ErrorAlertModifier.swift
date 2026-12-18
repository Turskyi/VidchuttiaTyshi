import SwiftUI
#if os(iOS) || os(tvOS) || os(visionOS)
import UIKit
#elseif canImport(AppKit)
import AppKit
#endif

struct ErrorAlertModifier: ViewModifier {
    @Binding var isPresented: Bool
    let errorMessage: String?

    @Environment(\.openURL) private var openURL

    private var supportURL: URL {
        URL(string: "https://turskyi.com/#/support")!
    }

    private var reportEmailURL: URL {
        let version = Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String ?? "1.3.0"
        let build = Bundle.main.infoDictionary?["CFBundleVersion"] as? String ?? "30"
        let systemVersion: String
        let model: String

        #if os(iOS) || os(tvOS) || os(visionOS)
        systemVersion = "iOS \(UIDevice.current.systemVersion)"
        model = UIDevice.current.model
        #else
        let osVersion = ProcessInfo.processInfo.operatingSystemVersion
        systemVersion = "macOS \(osVersion.majorVersion).\(osVersion.minorVersion).\(osVersion.patchVersion)"
        model = "Mac"
        #endif

        let songTitle = AudioPlayerService.shared.currentSong?.title ?? "None"
        let errorDetails = errorMessage ?? "Unknown error"

        let subject = "Sensilence Error Report".addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? ""
        let bodyText = """
        App Version: \(version) (\(build))
        Device: \(model) (\(systemVersion))
        Current Song: \(songTitle)
        Error Details: \(errorDetails)
        """
        let encodedBody = bodyText.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? ""
        return URL(string: "mailto:support@vidchuttiatyshi.com?subject=\(subject)&body=\(encodedBody)")!
    }

    func body(content: Content) -> some View {
        content
            .alert(Text(verbatim: LanguageManager.shared.errorTitle), isPresented: $isPresented) {
                Button {
                    openURL(supportURL)
                } label: {
                    Text(verbatim: LanguageManager.shared.supportButton)
                }
                Button {
                    openURL(reportEmailURL)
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
