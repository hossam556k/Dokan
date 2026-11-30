//
//  LoginViewModel.swift
//  Dokan
//
//  Created by MacBook Pro on 24/11/2026.
//

import Foundation

protocol LoginViewModelInput {
    func upadateEmail(_ text: String)
    func updateaPassword(_ text: String)
}
protocol LoginViewModelOutput {
    func configureOnButtonEnabled(onEnabled: @escaping (Bool) -> Void)
}


typealias LoginViewModelType = LoginViewModelInput & LoginViewModelOutput

class LoginViewModel {
    private var emailText: String = ""
    private var passwordText: String = ""
    private var onButtonEnabled: (Bool) -> Void = { _ in }
    
}

extension LoginViewModel: LoginViewModelInput {
    func upadateEmail(_ text: String) {
        emailText = text
        updateEnableState()
    }
    
    func updateaPassword(_ text: String) {
        passwordText = text
        updateEnableState()
    }
    
    
}

extension LoginViewModel: LoginViewModelOutput {
    func configureOnButtonEnabled(onEnabled: @escaping (Bool) -> Void) {
        self.onButtonEnabled = onEnabled
        updateEnableState()
    }
    
    
}

extension LoginViewModel {
    func updateEnableState() {
        let isEmailVailed = !emailText.isEmpty
        let isPasswordVailed = !passwordText.isEmpty
        let isButtonEnabled = isEmailVailed && isPasswordVailed
        
        onButtonEnabled(isButtonEnabled)
    }
}
