import UIKit

class PersonsViewController: UITableViewController {
    var persons: [Person] = []
    
    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Список пользователей"
        // Кнопка добавления нового объекта
        navigationItem.rightBarButtonItem = UIBarButtonItem(barButtonSystemItem: .add,
                                                            target: self,
                                                            action: #selector(addPerson))
        
        // Загрузка данных из plist
        PlistHandler.shared.loadData()
        persons = PlistHandler.shared.persons
    }
    
    // Количество секций
    override func numberOfSections(in tableView: UITableView) -> Int {
        return 1
    }
    
    // Количество рядов в секции
    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return persons.count
    }
    
    // Настройка ячейки
    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "Cell") ??
                   UITableViewCell(style: .subtitle, reuseIdentifier: "Cell")
        let person = persons[indexPath.row]
        cell.textLabel?.text = person.name
        cell.detailTextLabel?.text = "Возраст: \(person.age)"
        return cell
    }
    
    // Обработка нажатия на кнопку добавления нового пользователя
    @objc func addPerson() {
        let alert = UIAlertController(title: "Добавить пользователя", message: nil, preferredStyle: .alert)
        alert.addTextField { textField in
            textField.placeholder = "Имя пользователя"
        }
        alert.addTextField { textField in
            textField.placeholder = "Возраст"
            textField.keyboardType = .numberPad
        }
        
        let addAction = UIAlertAction(title: "Добавить", style: .default) { _ in
            guard let name = alert.textFields?[0].text, !name.isEmpty,
                  let ageText = alert.textFields?[1].text, let age = Int(ageText) else { return }
            
            let newPerson = Person(name: name, age: age)
            self.persons.append(newPerson)
            
            // Обновляем данные в обработчике
            PlistHandler.shared.persons = self.persons
            PlistHandler.shared.saveData()
            
            self.tableView.reloadData()
        }
        
        alert.addAction(addAction)
        alert.addAction(UIAlertAction(title: "Отмена", style: .cancel, handler: nil))
        present(alert, animated: true)
    }
}

