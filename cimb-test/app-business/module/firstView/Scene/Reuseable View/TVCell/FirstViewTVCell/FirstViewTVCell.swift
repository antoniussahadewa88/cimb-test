//
//  FirstViewTVCell.swift
//  cimb-test
//
//  Created by Antonius Krisna S on 24/09/25.
//

import UIKit

struct FirstViewTVCellPayload {
  var title : String = ""
  var body : String = ""
}

class FirstViewTVCell: UITableViewCell {
  
  @IBOutlet weak var lblTitleFirstView: UILabel!
  
  struct TVProperty{
      static let identifier : String = "FirstViewTVCellIdentifier"
      static let nibName = "FirstViewTVCell"
      static let title : String = ""
  }
  
  static let identifier = TVProperty.identifier
  static let nibName = TVProperty.nibName
  

  override func awakeFromNib() {
      super.awakeFromNib()
      // Initialization code
  }
  
  func setupView(payload: FirstViewTVCellPayload) {
    lblTitleFirstView.text = payload.title
  }
}
