import UIKit
import MapKit
import CoreLocation

class MapViewController: UIViewController, CLLocationManagerDelegate {

    var mapView: MKMapView!
    var locationManager: CLLocationManager!

    override func viewDidLoad() {
        super.viewDidLoad()
        // Устанавливаем фон, заголовок и т.д.
        view.backgroundColor = .white
        title = "Местоположение на карте"
        
        // Создание карты программно
        mapView = MKMapView(frame: view.bounds)
        mapView.translatesAutoresizingMaskIntoConstraints = false
        mapView.showsUserLocation = true      // Отображаем голубую точку текущего местоположения пользователя
        view.addSubview(mapView)
        
        // Авторасстановка границ карты по всему экрану
        NSLayoutConstraint.activate([
            mapView.topAnchor.constraint(equalTo: view.topAnchor),
            mapView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            mapView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            mapView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
        
        // Настройка location manager
        locationManager = CLLocationManager()
        locationManager.delegate = self
        locationManager.desiredAccuracy = kCLLocationAccuracyBest

        // Запрос разрешения на использование геолокации
        locationManager.requestWhenInUseAuthorization()
    }
    
    // Этот метод вызывается при изменении статуса авторизации
    func locationManagerDidChangeAuthorization(_ manager: CLLocationManager) {
        switch manager.authorizationStatus {
        case .authorizedWhenInUse, .authorizedAlways:
            // Если авторизация получена – запускаем обновление локации
            manager.startUpdatingLocation()
        case .denied, .restricted:
            print("Доступ к службам геолокации заблокирован.")
        case .notDetermined:
            // Если статус не определён, можно повторно запросить разрешение
            manager.requestWhenInUseAuthorization()
        @unknown default:
            break
        }
    }
    
    // Обработка обновлений местоположения
    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        // Берем последнее значение координат
        guard let location = locations.last else { return }
        print("Текущее местоположение: \(location.coordinate.latitude), \(location.coordinate.longitude)")
        
        // Центрируем карту по текущей локации
        let region = MKCoordinateRegion(
            center: location.coordinate,
            latitudinalMeters: 500,
            longitudinalMeters: 500
        )
        DispatchQueue.main.async {
            self.mapView.setRegion(region, animated: true)
        }
    }
    
    // Обработка ошибок получения локации
    func locationManager(_ manager: CLLocationManager, didFailWithError error: Error) {
        print("Ошибка определения местоположения: \(error.localizedDescription)")
    }
}

