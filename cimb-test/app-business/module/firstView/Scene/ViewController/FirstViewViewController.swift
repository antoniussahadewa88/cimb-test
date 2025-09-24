//
//  FirstViewViewController.swift
//  cimb-test
//
//  Created by Antonius Krisna S on 24/09/25.
//

import Foundation
import UIKit

class FirstViewViewController: UIViewController {
  
  @IBOutlet weak var tableData: UITableView!
  
  struct VCProperty {
      static let storyboard : String = "FirstView"
      static let identifier : String = "FirstViewViewControllerIdentifier"
  }
  
  var router : FirstViewRouter?
  var vm = FirstViewVM()
  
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
      self.vm.delegate = self
      self.vm.getDataFirstView()
  }
  
  func setupRouter(){
    self.router = FirstViewRouter(viewController: self)
  }
  
  func setupAction(){
      
  }
  
  func setupView(){
      self.setupTableView()
  }
}

extension FirstViewViewController {
  
  func setupTableView(){
      self.setupTableViewCell()
      
      let layout: UICollectionViewFlowLayout = UICollectionViewFlowLayout()
      let width = UIScreen.main.bounds.width
      layout.sectionInset = UIEdgeInsets(top: 20, left: 0, bottom: 0, right: 0)
      layout.itemSize = CGSize(width: (width-30) / 2, height: 100)
      layout.minimumInteritemSpacing = 0
      layout.minimumLineSpacing = 20
      layout.scrollDirection = .vertical
      
    //tableData!.collectionViewLayout = layout
      self.tableData.delegate = self
      self.tableData.dataSource = self
      self.tableData.showsVerticalScrollIndicator = false
  }
  
  func setupTableViewCell(){
      let nib = UINib(nibName: FirstViewTVCell.nibName, bundle: nil)
      self.tableData.register(nib, forCellReuseIdentifier: FirstViewTVCell.identifier)
  }
      
}

extension FirstViewViewController : FirstViewVMProtocol {
  func didSuccessFirstViewData(rep: [respFirstView]) {
    DispatchQueue.main.async {
      
      self.tableData.reloadData()
    }
  }
  
  func didErrFirstViewData() {
    DispatchQueue.main.async {
      
    }
  }
}

extension FirstViewViewController : UITableViewDelegate, UITableViewDataSource{
  func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
    return vm.firstCellSetup.count
  }
  
  func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
    let cell =  tableView.dequeueReusableCell(withIdentifier:FirstViewTVCell.identifier , for: indexPath)  as! FirstViewTVCell
    cell.setupView(payload: FirstViewTVCellPayload(title: self.vm.firstCellSetup[indexPath.row].title))
    return cell
  }
  
  func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
    let data = vm.firstCellSetup[indexPath.row]
    guard let vc = UIStoryboard(name:SecondViewViewController.VCProperty.storyboard, bundle:nil).instantiateViewController(withIdentifier: SecondViewViewController.VCProperty.identifier) as? SecondViewViewController
    else {
      return
    }
    vc.payload = data
    present(vc, animated: true)
  }
}
