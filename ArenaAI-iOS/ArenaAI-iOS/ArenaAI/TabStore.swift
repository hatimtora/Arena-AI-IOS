import Foundation
import WebKit

final class WebTab: Identifiable, ObservableObject {
    let id = UUID()
    let webView: WKWebView
    @Published var title: String = "Arena"
    @Published var url: URL?
    @Published var canGoBack: Bool = false
    @Published var canGoForward: Bool = false

    init(configuration: WKWebViewConfiguration) {
        webView = WKWebView(frame: .zero, configuration: configuration)
        webView.allowsBackForwardNavigationGestures = true
    }

    func load(_ url: URL) {
        webView.load(URLRequest(url: url))
    }
}

@MainActor
final class BrowserModel: ObservableObject {
    static let home = URL(string: "https://arena.ai")!

    @Published private(set) var tabs: [WebTab] = []
    @Published var selectedID: UUID?

    var selected: WebTab? { tabs.first { $0.id == selectedID } }

    init() {
        addTab()
    }

    func addTab() {
        let configuration = WKWebViewConfiguration()
        configuration.websiteDataStore = .default
        let tab = WebTab(configuration: configuration)
        tabs.append(tab)
        selectedID = tab.id
        tab.load(Self.home)
    }

    func select(_ tab: WebTab) {
        selectedID = tab.id
    }

    func close(_ tab: WebTab) {
        let wasSelected = selectedID == tab.id
        tabs.removeAll { $0.id == tab.id }
        if tabs.isEmpty {
            addTab()
        } else if wasSelected {
            selectedID = tabs.last?.id
        }
    }
}
