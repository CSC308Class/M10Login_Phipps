//
//  ViewController.swift
//  M3Login_Phipps
//
//  Created by Makendra Phipps on 2/3/26.
//

import UIKit

class ViewController: UIViewController {

    //Logical NOT: !boolean expr
    //Forced unwrapping: optional_expr!
    //Implicitly Unwrapped Optionals(IUO): type!
    
    @IBOutlet weak var loginID: UITextField!
    
    
    @IBOutlet weak var loginPassword: UITextField!
    
    
    @IBOutlet weak var loginSuccess: UILabel!
    
    
    @IBAction func loginConfirm(_ sender: Any) {
        
        /*
        let loginIDText = loginID.text!
        let loginPasswordText = loginPassword.text!
        
        // id = makendra
        // pw = 1234
        
        
        
        guard !loginIDText.isEmpty && !loginPasswordText.isEmpty else{
            loginSuccess.text = "Please input ID and PW!"
            return
        }
         
         */
        guard let loginIDText = loginID.text, !loginIDText.isEmpty else{
            if let pw = loginPassword.text, !pw.isEmpty{
                showAlert("Please enter an ID!")
            }
            else{
                showAlert("Please enter an ID and Password!")
            }
            return
        }
        guard let loginPasswordText = loginPassword.text, !loginPasswordText.isEmpty else{
            showAlert("Please enter a Password!")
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
    
    
    
    func showAlert(_ message: String){
        let alert = UIAlertController(title: "Error", message: message, preferredStyle: .alert)
        let okAction = UIAlertAction(title: "OK", style: .default, handler: nil)
        alert.addAction(okAction)
        present(alert, animated: true, completion: nil)
        return
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        loginID.becomeFirstResponder()
    }
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        loginID.becomeFirstResponder()
    }


}

