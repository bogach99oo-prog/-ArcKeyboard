import UIKit

@main
class AppDelegate: UIResponder, UIApplicationDelegate {
    var window: UIWindow?

    func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
        window = UIWindow(frame: UIScreen.main.bounds)
        window?.rootViewController = SetupViewController()
        window?.makeKeyAndVisible()
        return true
    }
}

class SetupViewController: UIViewController {
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground

        let stack = UIStackView()
        stack.axis = .vertical
        stack.spacing = 20
        stack.alignment = .center
        stack.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(stack)

        let titleLabel = UILabel()
        titleLabel.text = "ArcKeyboard"
        titleLabel.font = UIFont.boldSystemFont(ofSize: 28)

        let descLabel = UILabel()
        descLabel.text = "1. Нажмите кнопку ниже, чтобы открыть Настройки.\n2. Перейдите в Клавиатуры -> Новые клавиатуры.\n3. Выберите ArcKeyboard."
        descLabel.numberOfLines = 0
        descLabel.textAlignment = .center
        descLabel.font = UIFont.systemFont(ofSize: 16)
        descLabel.textColor = .secondaryLabel

        let settingsBtn = UIButton(type: .system)
        settingsBtn.setTitle("Открыть настройки iPhone", for: .normal)
        settingsBtn.titleLabel?.font = UIFont.boldSystemFont(ofSize: 17)
        settingsBtn.backgroundColor = .systemBlue
        settingsBtn.setTitleColor(.white, for: .normal)
        settingsBtn.layer.cornerRadius = 12
        settingsBtn.contentEdgeInsets = UIEdgeInsets(top: 14, left: 24, bottom: 14, right: 24)
        settingsBtn.addTarget(self, action: #selector(openSettings), for: .touchUpInside)

        stack.addArrangedSubview(titleLabel)
        stack.addArrangedSubview(descLabel)
        stack.addArrangedSubview(settingsBtn)

        NSLayoutConstraint.activate([
            stack.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            stack.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 24),
            stack.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -24)
        ])
    }

    @objc private func openSettings() {
        if let url = URL(string: UIApplication.openSettingsURLString) {
            UIApplication.shared.open(url)
        }
    }
}
