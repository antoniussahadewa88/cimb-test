//
//  serviceFirstView.swift
//  cimb-test
//
//  Created by Antonius Krisna S on 24/09/25.
//

import Foundation

class serviceFirstView {
    
    let client = RestHelper()
    
    func createUrl()-> String {
        let baseUrl : String = "https://jsonplaceholder.typicode.com/posts"
        let url : String = baseUrl
        return url
    }
    
  func getDataFirstView(completion:@escaping(ResultStatusResp<[respFirstView]>)->()) {
      let _ = client.get(
          url: createUrl(),
          responseType: [respFirstView].self,
          complete: { data in
              completion(.success(data))
          },
          errors: { error in
              completion(.failure(error.message ?? "Unknown error"))
          }
      )
  }
}
