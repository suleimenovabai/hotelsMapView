//
//  TableViewController.swift
//  mapKit
//
//  Created by Абай Сулейменов on 22.04.2026.
//

import UIKit

class TableViewController: UITableViewController {

    var arrayHotel = [Hotel(name: "Aloft Cupertino",
                            address: "10165 N De Anza Blvd, Cupertino, CA 95014.",
                            features: "Современный дизайн в стиле хай-тек, часто останавливаются сотрудники Apple.",
                            image: "Aloft",
                            grade: "4.0",
                            lat: 37.3325,
                            long: -122.0330),
                      Hotel(name: "Juniper Hotel Cupertino",
                            address: "10050 S De Anza Blvd, Cupertino, CA 95014.",
                            features: "Высокий рейтинг за комфорт и близость к Apple Park.",
                            image: "Juniper",
                            grade: "4.9",
                            lat: 37.3297,
                            long: -122.0320),
                      Hotel(name: "Hilton Garden Inn Cupertino",
                            address: "10741 N Wolfe Rd, Cupertino, CA 95014.",
                            features: "Один из ближайших вариантов, если нужно дойти до Apple Park Visitor Center пешком.",
                            image: "Hilton",
                            grade: "4.8",
                            lat: 37.3338,
                            long: -122.0115),
                      Hotel(name: "Residence Inn by Marriott San Jose Cupertino",
                            address: "19150 Stevens Creek Blvd, Cupertino, CA 95014.",
                            features: "Номера с кухнями, очень высокие оценки за чистоту.",
                            image: "Residence",
                            grade: "5.0",
                            lat: 37.3236,
                            long: -122.0077),
                      Hotel(name: "Cupertino Hotel",
                            address: "10889 N De Anza Blvd, Cupertino, CA 95014.",
                            features: "Бесплатные завтраки и открытый бассейн.",
                            image: "Cupertino",
                            grade: "4.7",
                            lat: 37.3361,
                            long: -122.0325)]

    override func viewDidLoad() {
        super.viewDidLoad()
        
        self.title = "Hotels"
        self.navigationController?.navigationBar.prefersLargeTitles = true

        // Uncomment the following line to preserve selection between presentations
        // self.clearsSelectionOnViewWillAppear = false

        // Uncomment the following line to display an Edit button in the navigation bar for this view controller.
        // self.navigationItem.rightBarButtonItem = self.editButtonItem
    }

    // MARK: - Table view data source

    override func numberOfSections(in tableView: UITableView) -> Int {
        // #warning Incomplete implementation, return the number of sections
        return 1
    }

    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        // #warning Incomplete implementation, return the number of rows
        return arrayHotel.count
    }

    
    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "Cell", for: indexPath)
        
        let hotel = arrayHotel[indexPath.row]
       
        let label = cell.viewWithTag(1001) as! UILabel
            label.text = hotel.name
            
        let labelAddress = cell.viewWithTag(1002) as! UILabel
            labelAddress.text = hotel.address

        let labelFeatures = cell.viewWithTag(1003) as! UILabel
            labelFeatures.text = hotel.features

        let imageView = cell.viewWithTag(1004) as! UIImageView
            imageView.image = UIImage(named: hotel.image)
        
        let labelGrade = cell.viewWithTag(1005) as! UILabel
            labelGrade.text = hotel.grade

        // Configure the cell...

        return cell
    }
    
    override func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 120
    }
    
    override func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let vc = storyboard?.instantiateViewController(withIdentifier: "ViewController") as! ViewController
        
        vc.hotel = arrayHotel[indexPath.row]
        
        navigationController?.pushViewController(vc, animated: true)
    }

    /*
    // Override to support conditional editing of the table view.
    override func tableView(_ tableView: UITableView, canEditRowAt indexPath: IndexPath) -> Bool {
        // Return false if you do not want the specified item to be editable.
        return true
    }
    */

    /*
    // Override to support editing the table view.
    override func tableView(_ tableView: UITableView, commit editingStyle: UITableViewCell.EditingStyle, forRowAt indexPath: IndexPath) {
        if editingStyle == .delete {
            // Delete the row from the data source
            tableView.deleteRows(at: [indexPath], with: .fade)
        } else if editingStyle == .insert {
            // Create a new instance of the appropriate class, insert it into the array, and add a new row to the table view
        }    
    }
    */

    /*
    // Override to support rearranging the table view.
    override func tableView(_ tableView: UITableView, moveRowAt fromIndexPath: IndexPath, to: IndexPath) {

    }
    */

    /*
    // Override to support conditional rearranging of the table view.
    override func tableView(_ tableView: UITableView, canMoveRowAt indexPath: IndexPath) -> Bool {
        // Return false if you do not want the item to be re-orderable.
        return true
    }
    */

    /*
    // MARK: - Navigation

    // In a storyboard-based application, you will often want to do a little preparation before navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        // Get the new view controller using segue.destination.
        // Pass the selected object to the new view controller.
    }
    */
}
