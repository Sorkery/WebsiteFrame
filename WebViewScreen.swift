import SwiftUI
import WebKit

struct WebViewScreen: UIViewRepresentable {
    func makeUIView(context: Context) -> WKWebView {
        let configuration = WKWebViewConfiguration()
        let webView = WKWebView(frame: .zero, configuration: configuration)
        webView.scrollView.contentInsetAdjustmentBehavior = .never
        webView.isOpaque = false
        webView.backgroundColor = .systemBackground
        webView.scrollView.backgroundColor = .systemBackground
        loadSavedURL(in: webView)
        return webView
    }

    func updateUIView(_ webView: WKWebView, context: Context) {
        loadSavedURL(in: webView)
    }

    private func loadSavedURL(in webView: WKWebView) {
        let saved = UserDefaults.standard.string(forKey: "WebsiteURL")?
            .trimmingCharacters(in: .whitespacesAndNewlines) ?? ""

        let candidate = saved.isEmpty ? "https://example.com" : saved
        let normalized = candidate.contains("://") ? candidate : "https://" + candidate

        guard let url = URL(string: normalized),
              let scheme = url.scheme?.lowercased(),
              ["http", "https"].contains(scheme),
              url.host != nil else {
            return
        }

        if webView.url?.absoluteString != url.absoluteString {
            webView.load(URLRequest(url: url))
        } else if webView.url == nil {
            webView.load(URLRequest(url: url))
        }
    }
}
