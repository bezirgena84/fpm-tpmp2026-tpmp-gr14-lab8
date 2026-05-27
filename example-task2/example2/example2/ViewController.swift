import UIKit

class ViewController: UIViewController {

    @IBOutlet weak var segmentedControl: UISegmentedControl!
    @IBOutlet weak var loginField: UITextField!
    @IBOutlet weak var passwordField: UITextField!
    @IBOutlet weak var registerView: UIView!
    @IBOutlet weak var emailField: UITextField!
    @IBOutlet weak var confirmPasswordField: UITextField!
    @IBOutlet weak var agreeSwitch: UISwitch!

    override func viewDidLoad() {
        super.viewDidLoad()

        // Скрыть форму регистрации по умолчанию
        registerView.isHidden = true

        // Проверяем, есть ли сохраненные данные
        if let _ = UserDefaults.standard.string(forKey: "login"),
           let _ = UserDefaults.standard.string(forKey: "pass") {
            // Если данные есть, переходим в закрытую зону
            performSegue(withIdentifier: "closeZone", sender: self)
        }
    }

    @IBAction func segmentChanged(_ sender: UISegmentedControl) {
        if sender.selectedSegmentIndex == 0 {
            // Логин
            registerView.isHidden = true
        } else {
            // Регистрация
            registerView.isHidden = false
        }
    }

    @IBAction func registerButtonTapped(_ sender: UIButton) {
        guard let login = loginField.text, !login.isEmpty,
              let email = emailField.text, !email.isEmpty,
              let password = passwordField.text, !password.isEmpty,
              let confirmPassword = confirmPasswordField.text, !confirmPassword.isEmpty,
              agreeSwitch.isOn else {
            showAlert(message: "Пожалуйста, заполните все поля и дайте согласие на правила.")
            return
        }

        if password != confirmPassword {
            showAlert(message: "Пароли не совпадают.")
            return
        }

        // Сохраняем данные в NSUserDefaults
        saveUserCredentials(login: login, password: password)

        // Переходим в закрытую зону
        performSegue(withIdentifier: "closeZone", sender: self)
    }

    @IBAction func loginButtonTapped(_ sender: UIButton) {
        guard let login = loginField.text, !login.isEmpty,
              let password = passwordField.text, !password.isEmpty else {
            showAlert(message: "Пожалуйста, заполните все поля.")
            return
        }

        // Проверяем наличие данных в NSUserDefaults
        if let savedLogin = UserDefaults.standard.string(forKey: "login"),
           let savedPassword = UserDefaults.standard.string(forKey: "pass"),
           savedLogin == login && savedPassword == password {
            // Авторизация успешна
            performSegue(withIdentifier: "closeZone", sender: self)
        } else {
            showAlert(message: "Неверный логин или пароль.")
        }
    }

    func saveUserCredentials(login: String, password: String) {
        let userDefaults = UserDefaults.standard
        userDefaults.set(login, forKey: "login")
        userDefaults.set(password, forKey: "pass")
        userDefaults.synchronize()
    }

    func showAlert(message: String) {
        let alert = UIAlertController(title: "Ошибка", message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true, completion: nil)
    }
}
