import UIKit
import WebKit

class ViewController: UIViewController {
    private var webView: WKWebView!

    override func viewDidLoad() {
        super.viewDidLoad()

        let darkColor = UIColor(red: 0.07, green: 0.07, blue: 0.07, alpha: 1.0)
        view.backgroundColor = darkColor

        let contentController = WKUserContentController()
        let jsSource = """
        const style = document.createElement('style');
        style.textContent = `
          html, body {
            background-color: #121212 !important;
            color: #e6e6e6 !important;
          }
        `;
        document.documentElement.appendChild(style);
        """
        let userScript = WKUserScript(source: jsSource, injectionTime: .atDocumentEnd, forMainFrameOnly: false)
        contentController.addUserScript(userScript)

        let config = WKWebViewConfiguration()
        config.userContentController = contentController

        webView = WKWebView(frame: view.bounds, configuration: config)
        webView.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        webView.isOpaque = false
        webView.backgroundColor = darkColor
        webView.scrollView.backgroundColor = darkColor

        view.addSubview(webView)

        if let url = URL(string: "https://www.uppgamecloud.com") {
            webView.load(URLRequest(url: url))
        }
    }
}
