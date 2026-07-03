//
//  Project: ReyesAdriana-HW3
//  EID: amr6834
//  Course: CS371L
//

import UIKit

class ViewController: UIViewController, TextChangeDelegate, ColorChangeDelegate {
    
    @IBOutlet weak var mainTextLabel: UILabel!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
    }
    
    // pass data foward before the seugue happens
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == "textSegue" {
            let destinationVC = segue.destination as! TextChangeViewController
            
            // pass string currently displaying in the label
            destinationVC.passedText = mainTextLabel.text
            
            // set VC as the delegate to get data back
            destinationVC.delegate = self
        } else if segue.identifier == "colorSegue" {
            let destinationVC = segue.destination as! ColorChangeViewController
            
            destinationVC.delegate = self
        }
    }

    // method for TextChangeDelegate
    func didChangeText(newText: String) {
        mainTextLabel.text = newText
    }
    
    // method for ColorChangeDelegate
    func didChangeColor(newColor: UIColor) {
        mainTextLabel.backgroundColor = newColor
    }
}

