//
//  ViewController.swift
//  mapKit
//
//  Created by Абай Сулейменов on 22.04.2026.
//

import UIKit
import MapKit

class ViewController: UIViewController {
    var hotel: Hotel?

    @IBOutlet weak var nameLabel: UILabel!
    @IBOutlet weak var addressLabel: UILabel!
    @IBOutlet weak var featuresLabel: UILabel!
    @IBOutlet weak var hotelImageView: UIImageView!
    @IBOutlet weak var mapView: MKMapView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        
        if let currentHotel = hotel {
                nameLabel.text = currentHotel.name
                addressLabel.text = currentHotel.address
                featuresLabel.text = currentHotel.features
                hotelImageView.image = UIImage(named: currentHotel.image)
            
            setupMap()
            }
    }
    
    func setupMap() {
        guard let hotel = hotel else { return }
 
        let location = CLLocationCoordinate2D(latitude: hotel.lat, longitude: hotel.long)
        let span = MKCoordinateSpan(latitudeDelta: 0.01, longitudeDelta: 0.01)
        let region = MKCoordinateRegion(center: location, span: span)
        mapView.setRegion(region, animated: true)
        
        let annotation = MKPointAnnotation()
        annotation.coordinate = location
        annotation.title = hotel.name
        mapView.addAnnotation(annotation)
    }
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == "showMap" {
            let destinationVC = segue.destination as! MapViewController
            destinationVC.hotel = self.hotel
        }
    }
}

