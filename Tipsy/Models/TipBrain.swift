import Foundation

struct TipBrain {
    private var billTotal: Double = 0.0
    private var tipPercentage: Double = 0.1
    private var numberOfPeople: Int = 2
    
    mutating func setBill(_ bill: Double) {
        billTotal = bill
    }
    
    mutating func setTip(_ tip: Double) {
        tipPercentage = tip
    }
    
    mutating func setPeople(_ people: Int) {
        numberOfPeople = people
    }
    
    func calculateTotalPerPerson() -> Double {
        return billTotal * (1 + tipPercentage) / Double(numberOfPeople)
    }
    
    func getFormattedResult() -> String {
        return String(format: "%.2f", calculateTotalPerPerson())
    }
    
    func getTipPercentage() -> Int {
        return Int(tipPercentage * 100)
    }
    
    func getNumberOfPeople() -> Int {
        return numberOfPeople
    }
}
