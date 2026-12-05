
import UIKit
import GoogleSignIn

class SceneDelegate: UIResponder, UIWindowSceneDelegate {

    var window: UIWindow?

    func scene(
        _ scene: UIScene,
        willConnectTo session: UISceneSession,
        options connectionOptions: UIScene.ConnectionOptions
    ) {
        guard let windowScene = scene as? UIWindowScene else {
            return
        }

        // UISceneに紐づいたウィンドウを作成
        let window = UIWindow(windowScene: windowScene)
        window.backgroundColor = .white
        window.rootViewController = loadViewController()

        self.window = window

        // 既存コードが参照するAppDelegate.windowを維持
        if let appDelegate = UIApplication.shared.delegate as? AppDelegate {
            appDelegate.window = window
        }

        // Unityから戻る際に使用するホストウィンドウ
        Unity.shared.setHostMainWindow(window)

        window.makeKeyAndVisible()

        // アプリ未起動時に渡されたURLへの対応
        for context in connectionOptions.urlContexts {
            _ = GIDSignIn.sharedInstance.handle(context.url)
        }
    }

    // Google Sign-Inの認証後のリダイレクト
    func scene(
        _ scene: UIScene,
        openURLContexts URLContexts: Set<UIOpenURLContext>
    ) {
        for context in URLContexts {
            if GIDSignIn.sharedInstance.handle(context.url) {
                break
            }
        }
    }
}
