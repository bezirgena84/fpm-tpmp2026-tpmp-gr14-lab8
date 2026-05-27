import UIKit
import CoreLocation

class LocationViewController: UIViewController, CLLocationManagerDelegate {

    // Создаем объект менеджера локаций
    var locationManager: CLLocationManager?
    
    // Метки для отображения координат
    let latitudeLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.text = "Latitude: --"
        label.font = UIFont.systemFont(ofSize: 18)
        return label
    }()
    
    let longitudeLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.text = "Longitude: --"
        label.font = UIFont.systemFont(ofSize: 18)
        return label
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        title = "Определение местоположения"
        setupUI()
        setupLocationManager()
    }
    
    /// Настройка пользовательского интерфейса
    func setupUI() {
        view.addSubview(latitudeLabel)
        view.addSubview(longitudeLabel)
        
        // Располагаем метки по центру экрана
        NSLayoutConstraint.activate([
            latitudeLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            latitudeLabel.centerYAnchor.constraint(equalTo: view.centerYAnchor, constant: -20),
            longitudeLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            longitudeLabel.topAnchor.constraint(equalTo: latitudeLabel.bottomAnchor, constant: 20)
        ])
    }
    
    /// Настройка менеджера локаций
    func setupLocationManager() {
        locationManager = CLLocationManager()
        guard let locationManager = locationManager else { return }
        
        locationManager.delegate = self              // Назначаем делегата
        locationManager.desiredAccuracy = kCLLocationAccuracyBest
        
        // Запрашиваем разрешение на использование локации
        locationManager.requestWhenInUseAuthorization()
        
        // Если службы геолокации включены, запускаем обновления
        if CLLocationManager.locationServicesEnabled() {
            locationManager.startUpdatingLocation()
        } else {
            print("Службы определения местоположения не активны")
        }
    }
    
    // MARK: - Методы делегата CLLocationManagerDelegate
    
    /// Вызывается при обновлении местоположения
    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        // Получаем последнее известное местоположение
        guard let location = locations.last else { return }
        let latitude = location.coordinate.latitude
        let longitude = location.coordinate.longitude
        
        // Обновляем UI на главном потоке
        DispatchQueue.main.async {
            self.latitudeLabel.text = "Latitude: \(String(format: "%.4f", latitude))"
            self.longitudeLabel.text = "Longitude: \(String(format: "%.4f", longitude))"
        }
    }
    
    /// Вызывается при возникновении ошибки определения местоположения
    func locationManager(_ manager: CLLocationManager, didFailWithError error: Error) {
        print("Ошибка определения местоположения: \(error.localizedDescription)")
    }
}


