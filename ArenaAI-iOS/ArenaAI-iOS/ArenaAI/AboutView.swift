import SwiftUI

struct AboutView: View {
    @Environment(\.dismiss) private var dismiss

    private var version: String {
        let v = Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String ?? "1.0"
        let b = Bundle.main.infoDictionary?["CFBundleVersion"] as? String ?? "1"
        return "Version \(v) (\(b))"
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack {
                Text("ArenaAI for iOS").font(.title2).bold()
                Spacer()
                Button("Done") { dismiss() }
            }
            Text("Unofficial independent wrapper")
                .font(.subheadline)
                .foregroundStyle(.secondary)
            Text("This is an unofficial, independent app that displays the Arena website (arena.ai) in a native wrapper. It is not affiliated with or endorsed by Arena / LMArena.\n\nPrivacy: the app saves no passwords, creates no accounts, and does not bypass any Arena policies. Your sign-in session is stored by the website itself in this app's standard web storage on your device.")
                .font(.footnote)
            Divider()
            Text(version)
                .font(.footnote)
                .foregroundStyle(.secondary)
            Spacer()
        }
        .padding(24)
    }
}
