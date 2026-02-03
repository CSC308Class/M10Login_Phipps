//
//  ViewController.swift
//  M3Login_Phipps
//
//  Created by Makendra Phipps on 2/3/26.
//

import UIKit

class ViewController: UIViewController {

    
    @IBOutlet weak var loginID: UITextField!
    
    
    @IBOutlet weak var loginPassword: UITextField!
    
    
    @IBOutlet weak var loginSuccess: UILabel!
    
    
    @IBAction func loginConfirm(_ sender: Any) {
        
        
        let loginIDText = loginID.text!
        let loginPasswordText = loginPassword.text!
        
        // id = makendra
        // pw = 1234
        
        
        //if loginIDText.count == 0 || loginPasswordText.count == 0
        /*
        if loginIDText.isEmpty || loginPasswordText.isEmpty{
            loginSuccess.text = "Please input ID and PW!"
            return
        }
         */
        
        
        //guard condition else{
        //      return
        //}
        // _____
        
        guard !loginIDText.isEmpty && !loginPasswordText.isEmpty else{
            loginSuccess.text = "Please input ID and PW!"
            return
        }
        
        
        /*
        if loginIDText == "makendra" && loginPasswordText == "1234" {
            loginSuccess.text = "Login Success!"
        } else {
            loginSuccess.text = "Login Fail!"
        }
         */
        
        loginSuccess.text = (loginIDText == "makendra" && loginPasswordText == "1234") ? "Login Success!" : "Login Fail!"
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
    }


}

