//
//  GenericAppActivity.swift
//  TestWallet
//
//  Created by Ron Jones on 9/22/25.
//

import UIKit
import PassKit
class Wallet {
    
    func getPassesWithButton(url: String, view: UIView) {
        let button = CustomPKButton()
        button.url = url
        button.parentView = view
        button.addTarget(self, action: #selector(getPassesFromButton(_ :)), for: .touchUpInside)
        button.center = view.center
        view.addSubview(button)
    }
    
    @objc func getPassesFromButton(_ sender: CustomPKButton) {
        fetchPassesFromServer(url: sender.url!) { result in
                DispatchQueue.main.async {
                    switch result {
                    case .success(let base64Passes):
                        if let addPassesVC = self.addPassesToWallet(base64Passes: base64Passes) {
                            sender.parentView!.parentViewController!.present(addPassesVC, animated: true, completion: nil)
                        }
                    case .failure(let error):
                        print("Failed to fetch passes from server: \(error.localizedDescription)")
                        // Handle the error, e.g., show an alert to the user.
                    }
                }
            }
        }
    
    func getPassesFromView(url: String, view: UIViewController) {
            
        fetchPassesFromServer(url: url) { result in
                DispatchQueue.main.async {
                    switch result {
                    case .success(let base64Passes):
                        if let addPassesVC = self.addPassesToWallet(base64Passes: base64Passes) {
                            view.present(addPassesVC, animated: true, completion: nil)
                        }
                    case .failure(let error):
                        print("Failed to fetch passes from server: \(error.localizedDescription)")
                        // Handle the error, e.g., show an alert to the user.
                    }
                }
            }
        }
    
    // Assume this is your API client or a function that handles the network request
    func fetchPassesFromServer(url: String, completion: @escaping (Result<[Data], Error>) -> Void) {
        // 1. Construct the URL for your API endpoint
        guard let url = URL(string: "https://uidev21.travelincapps.com/wapi/wallet/v1/ios/getCard/?device=ios&type=eitin&recordLocator=NU27PN&returnUnbundled=true") else {
            completion(.failure(NSError(domain: "URL Error", code: -1, userInfo: nil)))
            return
        }
        
        // 2. Simulate a network request using a URLSession data task
        // In a real app, this would be an actual network call.
        let task = URLSession.shared.dataTask(with: url) { data, response, error in
            if let error = error {
                completion(.failure(error))
                return
            }
            guard let data = data else {
                completion(.failure(NSError(domain: "Data Error", code: -1, userInfo: nil)))
                return
            }
          // 3. Decode the JSON response
            do {
                let decoder = JSONDecoder()
                let base64Passes = try decoder.decode(testResponse.self, from: data)
               let base64Strings = base64Passes.Data.map { self.convertBase64(base64String: $0)! }
//                print(base64Strings)
                completion(.success(base64Strings))
            } catch {
                completion(.failure(error))
            }
        }
        
        // Start the network task
        task.resume()
    }
    
    // The function to add the passes to the wallet, as shown previously
    func addPassesToWallet(base64Passes: [Data]) -> PKAddPassesViewController? {
        var pkPasses = [PKPass]()
        for base64String in base64Passes {
            
            do {
                let pass = try PKPass(data: base64String)
                pkPasses.append(pass)
            } catch {
                print("Error creating PKPass from data: \(error.localizedDescription)")
            }
        }
        
        guard !pkPasses.isEmpty else {
            print("No valid passes to add.")
            return nil
        }
        
        return PKAddPassesViewController(passes: pkPasses)
    }
 
    
    func presentPass(with data: Data, view: UIViewController) {
        do {
            // Initialize a pass object with the downloaded data
            let pass = try PKPass(data: data)


            // Create a view controller to present the pass
            let passLibrary = PKAddPassesViewController(pass: pass)

            // Make sure the view controller is not nil
            if let passVC = passLibrary {
                // Present the view controller
                view.present(passVC, animated: true)
            } else {
                print("Could not create PKAddPassesViewController")
            }

        } catch {
            print("Error creating pass object: \(error.localizedDescription)")
        }
    }
}


