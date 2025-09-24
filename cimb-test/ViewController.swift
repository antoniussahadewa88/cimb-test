//
//  ViewController.swift
//  cimb-test
//
//  Created by Antonius Krisna S on 24/09/25.
//

import UIKit

class ViewController: UIViewController {

  @IBOutlet weak var progressView: UIProgressView!
  
  var timer = Timer()
  var poseDuration = 20
  var currentPoseIndex = 0

  override func viewDidLoad() {
      super.viewDidLoad()
      // initialise the display
      setupView()
  }
  
  func setupView(){
    progressView.progress = 0.0
      timer = Timer.scheduledTimer(timeInterval: 1.0, target: self, selector: #selector(updateProgress), userInfo: nil, repeats: true)
  }
  
  @objc func updateProgress() {
      if progressView.progress < 1.0 {
        progressView.progress += 0.1
      } else {
        self.timer.invalidate()
        guard let vc = UIStoryboard(name:FirstViewViewController.VCProperty.storyboard, bundle:nil).instantiateViewController(withIdentifier: FirstViewViewController.VCProperty.identifier) as? FirstViewViewController
        else {
          return
        }
        present(vc, animated: true)
      }
  }


}

