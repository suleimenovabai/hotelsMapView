//
//  MapViewController.swift
//  mapKit
//
//  Created by Абай Сулейменов on 22.04.2026.
//

import UIKit
import MapKit

class MapViewController: UIViewController {
    @IBOutlet weak var fullMapView: MKMapView!
    
    var hotel: Hotel?
    
    let userLocation = CLLocationCoordinate2D(latitude: 37.3349, longitude: -122.0091)
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        fullMapView.delegate = self
        
        if let hotel = hotel {
                    title = hotel.name
                    setupRoute(to: hotel)
                }

        // Do any additional setup after loading the view.
    }
    
    func setupRoute(to hotel: Hotel) {
            let destinationLocation = CLLocationCoordinate2D(latitude: hotel.lat, longitude: hotel.long)
            
            let hotelAnnotation = MKPointAnnotation()
            hotelAnnotation.coordinate = destinationLocation
            hotelAnnotation.title = hotel.name
            
            let userAnnotation = MKPointAnnotation()
            userAnnotation.coordinate = userLocation
            userAnnotation.title = "Я здесь"
            
            fullMapView.addAnnotations([hotelAnnotation, userAnnotation])
            
            let directionRequest = MKDirections.Request()

            let sourceItem = MKMapItem(location: CLLocation(latitude: userLocation.latitude, longitude: userLocation.longitude), address: nil)
            let destinationItem = MKMapItem(location: CLLocation(latitude: destinationLocation.latitude, longitude: destinationLocation.longitude), address: nil)
        
            directionRequest.source = sourceItem
            directionRequest.destination = destinationItem

            directionRequest.transportType = .automobile
            
            let directions = MKDirections(request: directionRequest)
            directions.calculate { (response, error) in
                guard let response = response else { return }
                
                let route = response.routes[0]
                self.fullMapView.addOverlay(route.polyline, level: .aboveRoads)
               
                let rect = route.polyline.boundingMapRect
                self.fullMapView.setVisibleMapRect(rect, edgePadding: UIEdgeInsets(top: 60, left: 60, bottom: 60, right: 60), animated: true)
            }
        }
    }

extension MapViewController: MKMapViewDelegate {
    func mapView(_ mapView: MKMapView, rendererFor overlay: MKOverlay) -> MKOverlayRenderer {
        let renderer = MKPolylineRenderer(overlay: overlay)
        renderer.strokeColor = .systemBlue
        renderer.lineWidth = 4.0
        return renderer
    }
}
