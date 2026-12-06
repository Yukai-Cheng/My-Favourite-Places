import UIKit

// MARK: - Quanju Bianliang

var places = [[String : String]()]
var currentPlace = -1

// MARK: - Shuju Baocun Yu Duqu

let placesKey = "places"

func savePlaces() {
    UserDefaults.standard.set(places, forKey: placesKey)
}

func loadPlaces() {
    if let savedPlaces = UserDefaults.standard.array(forKey: placesKey) as? [[String : String]] {
        places = savedPlaces
    }
}

class PlacesViewController: UITableViewController {

    // MARK: - Jiemian Lianjie

    @IBOutlet var table: UITableView!

    // MARK: - Shitu Shengming Zhouqi

    override func viewDidLoad() {
        super.viewDidLoad()
        loadPlaces()
        navigationItem.leftBarButtonItem = editButtonItem
    }

    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        if places.count == 1 && places[0].count == 0 {
            places.remove(at: 0)
            places.append(["name":"Ashton Building", "lat": "53.406566", "lon": "-2.966531"])
            savePlaces()
        }
        currentPlace = -1
        table.reloadData()
    }

    // MARK: - Biaoge Shujuyuan

    override func numberOfSections(in tableView: UITableView) -> Int {
        return 1
    }

    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return places.count
    }

    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "myCell", for: indexPath)
        var content = UIListContentConfiguration.cell()
        if places[indexPath.row]["name"] != nil {
            content.text = places[indexPath.row]["name"]
        }
        cell.contentConfiguration = content
        return cell
    }

    // MARK: - Xuanze Didian

    override func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        currentPlace = indexPath.row
        performSegue(withIdentifier: "toMap", sender: nil)
    }

    // MARK: - Bianji Yu Shanchu

    override func tableView(_ tableView: UITableView, canEditRowAt indexPath: IndexPath) -> Bool {
        return true
    }

    override func tableView(_ tableView: UITableView, commit editingStyle: UITableViewCell.EditingStyle, forRowAt indexPath: IndexPath) {
        if editingStyle == .delete {
            places.remove(at: indexPath.row)
            savePlaces()
            tableView.deleteRows(at: [indexPath], with: .fade)
        }
    }
}
