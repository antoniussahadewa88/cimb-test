//
//  viewModelFirstView.swift
//  cimb-test
//
//  Created by Antonius Krisna S on 24/09/25.
//

import Foundation

protocol FirstViewVMProtocol: AnyObject {
    func didSuccessFirstViewData(rep: [respFirstView])
    func didErrFirstViewData()
}

class FirstViewVM {
    
    struct VMProperty {
        static let exampleDouble: Double = 0.0
        static let exampleString: String = ""
        static let exampleInt: Int = 0
    }
    
    let service = serviceFirstView()
    weak var delegate: FirstViewVMProtocol?
    
    var firstCellSetup: [FirstViewTVCellPayload] = []
}

extension FirstViewVM {
    
    func setDataTVCell(data: [respFirstView]) -> [FirstViewTVCellPayload] {
        return data.map { item in
            FirstViewTVCellPayload(
                title: item.title ?? "",
                body: item.body ?? ""
            )
        }
    }
    
    func getDataFirstView() {
        service.getDataFirstView { res in
            switch res {
            case .serverBussy:
                self.delegate?.didErrFirstViewData()
                
            case .failure:
                self.delegate?.didErrFirstViewData()
                
            case .success(let resp):
                self.firstCellSetup = self.setDataTVCell(data: resp)
                self.delegate?.didSuccessFirstViewData(rep: resp)
            }
        }
    }
}
