//
//  SecondViewViewController.swift
//  cimb-test
//
//  Created by Antonius Krisna S on 24/09/25.
//

import Foundation
import UIKit

class SecondViewViewController: UIViewController {
  
  @IBOutlet weak var lblTitleDetail: UILabel!
  @IBOutlet weak var lblBodyDetail: UILabel!
  
  struct VCProperty {
      static let storyboard : String = "FirstView"
      static let identifier : String = "SecondViewViewControllerIdentifier"
  }
  
  var payload: FirstViewTVCellPayload?
  var vm = SecondViewVM()
  
  override func viewWillAppear(_ animated: Bool) {
      self.navigationController?.setNavigationBarHidden(false, animated: animated)
      self.navigationItem.setHidesBackButton(true, animated: true)
  }
  
  override func viewDidLoad() {
      super.viewDidLoad()
      self.setupVM()
      self.setupRouter()
      self.setupView()
      self.setupAction()
  }
  
  func setupVM(){
      //self.vm.delegate = self
  }
  
  func setupRouter(){
    //self.router = SecondViewRouter(viewController: self)
  }
  
  func setupAction(){
      //
  }
  
  func setupView(){
    lblTitleDetail.text = payload?.title
    lblBodyDetail.text = payload?.body
  }
}
