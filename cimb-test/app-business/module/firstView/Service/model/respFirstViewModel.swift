//
//  respFirstViewModel.swift
//  cimb-test
//
//  Created by Antonius Krisna S on 24/09/25.
//

import Foundation

struct respFirstView: Decodable {
    var userId: Int?
    var id: Int?
    var title: String?
    var body: String?
}

struct ApiErrorDto : Decodable {
    var status: Int?
    var message: String?
}
     
