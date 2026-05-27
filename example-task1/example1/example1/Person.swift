import Foundation

// Модель объекта
struct Person: Codable {
    let name: String
    let age: Int
}

class PlistHandler {
    static let shared = PlistHandler()
    var persons: [Person] = []
    private let plistFileName = "Data.plist"
    
    // Путь к файлу в директории Documents
    private func filePath() -> URL {
        let fileManager = FileManager.default
        let urls = fileManager.urls(for: .documentDirectory, in: .userDomainMask)
        return urls[0].appendingPathComponent(plistFileName)
    }
    
    // Копирование файла из bundle в Documents (если еще не скопирован)
    private func copyPlistIfNeeded() {
        let fileManager = FileManager.default
        let docPath = filePath()
        if !fileManager.fileExists(atPath: docPath.path) {
            if let bundlePath = Bundle.main.url(forResource: "Data", withExtension: "plist") {
                do {
                    try fileManager.copyItem(at: bundlePath, to: docPath)
                } catch {
                    print("Ошибка копирования файла: \(error.localizedDescription)")
                }
            } else {
                print("Файл Data.plist не найден в bundle")
            }
        }
    }
    
    // Загрузка данных из plist
    func loadData() {
        copyPlistIfNeeded()
        let url = filePath()
        do {
            let data = try Data(contentsOf: url)
            let decoder = PropertyListDecoder()
            persons = try decoder.decode([Person].self, from: data)
        } catch {
            print("Ошибка чтения plist: \(error.localizedDescription)")
        }
    }
    
    // Сохранение данных в plist
    func saveData() {
        let url = filePath()
        do {
            let encoder = PropertyListEncoder()
            encoder.outputFormat = .xml
            let data = try encoder.encode(persons)
            try data.write(to: url)
        } catch {
            print("Ошибка записи plist: \(error.localizedDescription)")
        }
    }
}
