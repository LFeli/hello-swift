import UIKit

var nameVar: String = "Lucas" // alterable variable
let const: String = "Hello World!" // constant


class Car {
    var carName: String
    var engine: String
    var numberOfWheels: Int
    var numberOfSeats: Int

    init(
        carName: String,
        engine: String,
        numberOfWheels: Int,
        numberOfSeats: Int
    ) {
        self.carName = carName
        self.engine = engine
        self.numberOfWheels = numberOfWheels
        self.numberOfSeats = numberOfSeats
    }
    
    public func getNumberOfSeats() -> Int {
        return numberOfSeats
    }
}

let chaser: Car = Car(carName: "Chaser", engine: "Inline 6", numberOfWheels: 4, numberOfSeats: 5)
chaser.getNumberOfSeats()
