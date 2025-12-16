import Foundation
@Observable
class DataManager {
    var cars: [Car] = []
    var isLoading = false
     
    func loadCars() async {
        isLoading = true
       
        
        do {
            print("⏳ Loading car data...")
            try await Task.sleep(for: .seconds(1))
            
            //load cars
            print("✅ Data loaded successfully.")
            let response: CarsResponse = load("cars.json")
            cars = response.cars

            
        } catch {
            print("❌ Failed to load cars:", error)
        }
        
        isLoading = false
    }
    
}

func load<T: Decodable>(_ filename: String) -> T {
    let data: Data
    
    guard let file = Bundle.main.url(forResource: filename, withExtension: nil)
    else {
        fatalError("Couldn't find \(filename) in main bundle.")
    }
    
    do {
        data = try Data(contentsOf: file)
    } catch {
        fatalError("Couldn't load \(filename) from main bundle:\n\(error)")
    }
    
    do {
        let decoder = JSONDecoder()
        return try decoder.decode(T.self, from: data)
    } catch {
        fatalError("Couldn't parse \(filename) as \(T.self):\n\(error)")
    }
}
