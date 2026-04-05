import UIKit

class CalculatorViewController: UIViewController {
    
    @IBOutlet weak var billTextField: UITextField!
    @IBOutlet weak var zeroPctButton: UIButton!
    @IBOutlet weak var tenPctButton: UIButton!
    @IBOutlet weak var twentyPctButton: UIButton!
    @IBOutlet weak var splitNumberLabel: UILabel!
    
    var tipBrain = TipBrain()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        tenPctButton.isSelected = true
        splitNumberLabel.text = "2"
    }
        
    @IBAction func tipChanged(_ sender: UIButton) {
        billTextField.endEditing(true)
        
        zeroPctButton.isSelected = false
        tenPctButton.isSelected = false
        twentyPctButton.isSelected = false
        sender.isSelected = true
        
        let buttonTitle = sender.currentTitle!
        let tipValue = Double(buttonTitle.dropLast())! / 100
        tipBrain.setTip(tipValue)
    }
    
    @IBAction func stepperValueChanged(_ sender: UIStepper) {
        splitNumberLabel.text = String(format: "%.0f", sender.value)
        tipBrain.setPeople(Int(sender.value))
    }
    
    @IBAction func calculatePressed(_ sender: Any) {
        if let bill = Double(billTextField.text ?? "") {
            tipBrain.setBill(bill)
        }
        performSegue(withIdentifier: "goToResults", sender: self)
    }
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == "goToResults" {
            let destinationVC = segue.destination as! ResultsViewController
            destinationVC.result = tipBrain.getFormattedResult()
            destinationVC.tip = tipBrain.getTipPercentage()
            destinationVC.split = tipBrain.getNumberOfPeople()
        }
    }
}
