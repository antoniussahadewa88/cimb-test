//
//  Service-Enum.swift
//  cimb-test
//
//  Created by Antonius Krisna S on 24/09/25.
//

import Foundation

enum ResultStatusResp<Value> {
    case success(Value)
    case failure(String)
    case serverBussy
}
