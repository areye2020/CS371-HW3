//
//  Project: ReyesAdriana-HW3
//  EID: amr6834
//  Course: CS371L
//

import UIKit

protocol TextChangeDelegate {
    func didChangeText(newText: String)
}

class TextChangeViewController: UIViewController {
    
    @IBOutlet weak var textField: UITextField!
    
    // variables to hold data thats passed in & the delegate refrence
    var passedText: String?
    var delegate: TextChangeDelegate?
    
    
    override func viewDidLoad() {
        super.viewDidLoad()

        // if there was data passed from mainVC, show it in the text field
        if let text = passedText {
            textField.text = text
        }
    }
    
    @IBAction func saveButtonPressed(_ sender: Any) {
        // update label in mainVC using protocol delegate method
        if let updatedText = textField.text {
            delegate?.didChangeText(newText: updatedText)
        }
    }

}
