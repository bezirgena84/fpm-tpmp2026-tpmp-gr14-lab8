import UIKit
import CoreData

class ViewController: UIViewController, UITableViewDataSource {

    // MARK: - IBOutlets
    @IBOutlet weak var studentNameTextField: UITextField!
    @IBOutlet weak var tableView: UITableView!

    // MARK: - Properties
    var students = [NSManagedObject]()

    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        // Дополнительная настройка, например, установка источника данных
        tableView.dataSource = self
    }
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        loadStudents()
    }
    
    func loadStudents() {
            guard let appDelegate = UIApplication.shared.delegate as? AppDelegate else { return }
            let managedObjectContext = appDelegate.persistentContainer.viewContext
            
            let fetchRequest = NSFetchRequest<NSManagedObject>(entityName: "Students")
            
            do {
                students = try managedObjectContext.fetch(fetchRequest)
                tableView.reloadData()
            } catch let error as NSError {
                print("Data loading error: \(error)")
            }
        }
        
        // MARK: - Table View Data Source
        func numberOfSections(in tableView: UITableView) -> Int {
            return 1
        }

        func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
            return students.count
        }

        func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
            let cell = tableView.dequeueReusableCell(withIdentifier: "studentCell", for: indexPath)
            let student = students[indexPath.row]
            
            if let name = student.value(forKey: "name") as? String {
                cell.textLabel?.text = name
            } else {
                cell.textLabel?.text = "(нет имени)"
            }
            
            return cell
        }

        // Использование performBatchUpdates для группировки операций удаления.
        func tableView(_ tableView: UITableView,
                       commit editingStyle: UITableViewCell.EditingStyle,
                       forRowAt indexPath: IndexPath) {
            if editingStyle == .delete {
                guard let appDelegate = UIApplication.shared.delegate as? AppDelegate else { return }
                let managedObjectContext = appDelegate.persistentContainer.viewContext
                
                managedObjectContext.delete(students[indexPath.row])
                
                do {
                    try managedObjectContext.save()
                    students.remove(at: indexPath.row)
                    tableView.performBatchUpdates({
                        tableView.deleteRows(at: [indexPath], with: .left)
                    }, completion: nil)
                } catch let error as NSError {
                    print("Data removing error: \(error)")
                }
            }
        }
    // MARK: - IBActions
    @IBAction func addStudentButton(sender: AnyObject) {
           guard let text = studentNameTextField.text?.trimmingCharacters(in: .whitespacesAndNewlines),
                 !text.isEmpty else {
               studentNameTextField.text = "Введите данные!"
               return
           }
           
           guard let appDelegate = UIApplication.shared.delegate as? AppDelegate else { return }
           let managedObjectContext = appDelegate.persistentContainer.viewContext

           let newStudent = NSEntityDescription.insertNewObject(forEntityName: "Students", into: managedObjectContext)
           newStudent.setValue(text, forKey: "name")

           do {
               try managedObjectContext.save()
               students.append(newStudent)
               studentNameTextField.text = ""
               tableView.reloadData()
               
               // Закрытие клавиатуры асинхронно, что позволяет корректно обновить интерфейс
               DispatchQueue.main.async {
                   self.view.endEditing(true)
               }
           } catch let error as NSError {
               print("Data saving error: \(error)")
           }
       }
}

