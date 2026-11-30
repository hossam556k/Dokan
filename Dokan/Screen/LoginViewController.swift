//
//  LoginViewController.swift
//  Dokan
//
//  Created by MacBook Pro on 19/11/2026.
//

import UIKit

class LoginViewController: UIViewController {
    // MARK: - Outlites
    
    @IBOutlet private weak var passwordTextFiled: UITextField!
    @IBOutlet private weak var emailTextFiled: UITextField!
    @IBOutlet private weak var sumbitButton: UIButton!
    // MARK: - Properties
    private let viewModel: LoginViewModel
    
    // MARK: Lifecycle
    
    init(viewModel: LoginViewModel){
        self.viewModel = viewModel
        
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
   
    
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
        blindViewModel()
        blindTextFiled()
                   
        }
        }
    
   
    
extension  LoginViewController {
    @objc func didChangeEmailTextFiled(_ textField: UITextField) {
        viewModel.upadateEmail(textField.text ?? "")
    }
    @objc func didChangePasswordTextFiled(_ textField: UITextField) {
        viewModel.updateaPassword(textField.text ?? "")
    }
}
    extension LoginViewController {
        func blindViewModel() {
            viewModel.configureOnButtonEnabled { [weak self] isEnabled in
                self?.sumbitButton.isEnabled = isEnabled
            }
        }
            func blindTextFiled() {
                emailTextFiled.addTarget(self, action: #selector(didChangeEmailTextFiled(_:)), for: .editingChanged)
                passwordTextFiled.addTarget(self, action: #selector(didChangePasswordTextFiled(_:)), for: .editingChanged)


            }
    }







