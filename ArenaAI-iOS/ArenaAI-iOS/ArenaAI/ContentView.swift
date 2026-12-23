import SwiftUI

struct ContentView: View {
    @StateObject private var browser = BrowserModel()
    @State private var showAbout = false

    var body: some View {
        VStack(spacing: 0) {
            TabStripView(browser: browser)
            Divider()
            if let tab = browser.selected {
                ArenaWebView(tab: tab)
                    .id(tab.id)
            }
            Divider()
            ToolbarView(browser: browser, showAbout: $showAbout)
        }
        .sheet(isPresented: $showAbout) {
            AboutView()
        }
    }
}

struct TabStripView: View {
    @ObservedObject var browser: BrowserModel

    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 8) {
                ForEach(browser.tabs) { tab in
                    HStack(spacing: 6) {
                        Button {
                            browser.select(tab)
                        } label: {
                            Text(tab.title.isEmpty ? "Arena" : tab.title)
                                .lineLimit(1)
                                .font(.system(size: 13, weight: browser.selectedID == tab.id ? .semibold : .regular))
                                .foregroundStyle(browser.selectedID == tab.id ? Color.white : Color.primary)
                                .frame(maxWidth: 160)
                        }
                        Button {
                            browser.close(tab)
                        } label: {
                            Image(systemName: "xmark.circle.fill")
                                .font(.system(size: 12))
                                .foregroundStyle(browser.selectedID == tab.id ? Color.white.opacity(0.8) : Color.secondary)
                        }
                    }
                    .padding(.horizontal, 12)
                    .padding(.vertical, 7)
                    .background(browser.selectedID == tab.id ? Color.accentColor : Color(uiColor: .secondarySystemBackground))
                    .clipShape(Capsule())
                }
                Button {
                    browser.addTab()
                } label: {
                    Image(systemName: "plus.circle.fill")
                        .font(.system(size: 20))
                }
                .padding(.leading, 4)
            }
            .padding(.horizontal, 12)
            .padding(.vertical, 8)
        }
        .background(Color(uiColor: .systemBackground))
    }
}

struct ToolbarView: View {
    @ObservedObject var browser: BrowserModel
    @Binding var showAbout: Bool

    var body: some View {
        if let tab = browser.selected {
            HStack(spacing: 24) {
                Button {
                    tab.webView.goBack()
                } label: {
                    Image(systemName: "chevron.left")
                }
                .disabled(!tab.canGoBack)

                Button {
                    tab.webView.goForward()
                } label: {
                    Image(systemName: "chevron.right")
                }
                .disabled(!tab.canGoForward)

                Button {
                    tab.webView.reload()
                } label: {
                    Image(systemName: "arrow.clockwise")
                }

                Spacer()

                if let url = tab.url {
                    ShareLink(item: url) {
                        Image(systemName: "square.and.arrow.up")
                    }
                    Button {
                        UIApplication.shared.open(url)
                    } label: {
                        Image(systemName: "safari")
                    }
                }

                Button {
                    showAbout = true
                } label: {
                    Image(systemName: "info.circle")
                }
            }
            .font(.system(size: 18))
            .tint(.primary)
            .padding(.horizontal, 20)
            .padding(.vertical, 11)
            .background(Color(uiColor: .systemBackground))
        }
    }
}
