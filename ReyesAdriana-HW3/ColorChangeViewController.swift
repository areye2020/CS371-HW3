//
//  ColorChangeViewController.swift
//  ReyesAdriana-HW3
//
//  Created by Adriana Monica Reyes on 6/23/26.
//

import UIKit

protocol ColorChangeDelegate {
    func didChangeColor(newColor: UIColor)
}

class ColorChangeViewController: UIViewController {
    
    var delegate: ColorChangeDelegate?

    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
    }
    
    @IBAction func blueButtonPressed(_ sender: UIButton) {
        // pass color back to mainVC
        delegate?.didChangeColor(newColor: UIColor.blue)
    }
    
    @IBAction func redButtonPressed(_ sender: UIButton) {
        //pass color back to mainVC
        delegate?.didChangeColor(newColor: UIColor.red)
    }

}
