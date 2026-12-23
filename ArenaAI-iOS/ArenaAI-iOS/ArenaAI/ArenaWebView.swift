import SwiftUI
import UIKit
import WebKit

struct ArenaWebView: UIViewRepresentable {
    @ObservedObject var tab: WebTab

    func makeCoordinator() -> Coordinator { Coordinator() }

    func makeUIView(context: Context) -> WKWebView {
        let webView = tab.webView
        webView.navigationDelegate = context.coordinator
        context.coordinator.observe(tab)
        return webView
    }

    func updateUIView(_ webView: WKWebView, context: Context) {
        if context.coordinator.tabID != tab.id {
            webView.navigationDelegate = context.coordinator
            context.coordinator.observe(tab)
        }
    }

    static func dismantleUIView(_ webView: WKWebView, coordinator: Coordinator) {
        webView.navigationDelegate = nil
    }

    final class Coordinator: NSObject, WKNavigationDelegate {
        private(set) var tabID: UUID?
        private var observations: [NSKeyValueObservation] = []

        func observe(_ tab: WebTab) {
            tabID = tab.id
            observations.forEach { $0.invalidate() }
            observations = []
            let webView = tab.webView

            observations.append(webView.observe(\.title, options: [.initial, .new]) { [weak tab] view, _ in
                let title = view.title
                DispatchQueue.main.async { tab?.title = title ?? "Arena" }
            })
            observations.append(webView.observe(\.url, options: [.initial, .new]) { [weak tab] view, _ in
                let url = view.url
                DispatchQueue.main.async { tab?.url = url }
            })
            observations.append(webView.observe(\.canGoBack, options: [.initial, .new]) { [weak tab] view, _ in
                let back = view.canGoBack
                DispatchQueue.main.async { tab?.canGoBack = back }
            })
            observations.append(webView.observe(\.canGoForward, options: [.initial, .new]) { [weak tab] view, _ in
                let forward = view.canGoForward
                DispatchQueue.main.async { tab?.canGoForward = forward }
            })
        }

        func webView(_ webView: WKWebView,
                     decidePolicyFor navigationAction: WKNavigationAction,
                     decisionHandler: @escaping (WKNavigationActionPolicy) -> Void) {
            if let url = navigationAction.request.url,
               let scheme = url.scheme?.lowercased(),
               scheme != "http", scheme != "https", scheme != "about" {
                UIApplication.shared.open(url)
                decisionHandler(.cancel)
                return
            }
            decisionHandler(.allow)
        }
    }
}
