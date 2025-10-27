import UIKit

var nameVar: String = "Lucas" // alterable variable
let const: String = "Hello World!" // constant


class Car {
	var carName: String
	var engine: String
	var numberOfWheels: Int
	var numberOfSeats: Int
	var wheelSize: Int?
	
	init(
		carName: String,
		engine: String,
		numberOfWheels: Int,
		numberOfSeats: Int,
		wheelSize: Int? = nil
	) {
		self.carName = carName
		self.engine = engine
		self.numberOfWheels = numberOfWheels
		self.numberOfSeats = numberOfSeats
		self.wheelSize = wheelSize
	}
	
	public func getNumberOfSeats() -> Int {
		return numberOfSeats
	}
}

let chaser: Car = Car(carName: "Chaser", engine: "Inline 6", numberOfWheels: 4, numberOfSeats: 5, wheelSize: 18)
let golf: Car = Car(carName: "Golf", engine: "Inline 4", numberOfWheels: 4, numberOfSeats: 5)

print(chaser.wheelSize)
print(golf.wheelSize)

if !(chaser.carName == golf.carName) {
	print("The cars have different names")
}

// create a conditional that can be used just in scope of function
if let sizeChaser = chaser.wheelSize, let sizeGolf = golf.wheelSize {
	if (sizeChaser == sizeGolf) {
		print ("Both wheels size is same")
	}
	
	print ("Both weels have different sizes")
} else {
	print("Some variable of size don't exists")
}

func getWheelSize(car: Car) -> Int {
	// guard let is a function that create a variable that can be reusable in outside scope
	//
	// the guard is a way to works with optional values too.
	guard let wheelSize = car.wheelSize else {
		print("Car don't have a vlaue for wheelSize")
		
		return 0
	}
	
	return wheelSize
}

chaser.getNumberOfSeats()
getWheelSize(car: golf)
