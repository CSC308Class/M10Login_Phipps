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
    
    
    @IBOutlet weak var loginButtonOutlet: UIButton!
    
    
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

extension ViewController: UITextFieldDelegate{
    
    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
        
        //print(#function, textField.text, string)
        var finalID = loginID.text ?? ""
        var finalPW = loginPassword.text ?? ""
        
        if textField == loginID{
            guard let range = Range(range, in: finalID) else{
                return true
            }
            finalID = finalID.replacingCharacters(in: range, with: string)
        } else if textField == loginPassword{
            guard let range = Range(range, in: finalPW) else{
                return true
            }
            finalPW = finalPW.replacingCharacters(in: range, with: string)
        }
        
        loginButtonOutlet.isEnabled = !finalID.isEmpty && !finalPW.isEmpty
        
        return true
    }
    
    func textFieldShouldEndEditing(_ textField: UITextField) -> Bool {
        
        if textField == loginID{
            let cnt = textField.text?.count ?? 0
            let isValidID = (6...12).contains(cnt)
            textField.layer.borderWidth = isValidID ? 0 : 2
            textField.layer.borderColor = isValidID ? nil : UIColor.red.cgColor
            textField.layer.cornerRadius = isValidID ? 0 : 8
            textField.tintColor = isValidID ? view.tintColor : .red
            
            return isValidID
        }
        return true
    }
    
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        switch textField{
        case loginID:
            loginPassword.becomeFirstResponder()
        case loginPassword:
            loginConfirm(self)
        default:
            break
        }
        
        print(#function, textField)
        return false
    }
}

