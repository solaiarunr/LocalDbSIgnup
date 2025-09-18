//
//  SignUpVc.swift
//  LocalDbSignUp
//
//  Created by HTS-PRO-2018 on 01/08/25.
//

import UIKit

class SignUpVc: UIViewController {

    // UI Elements
    let scrollView = UIScrollView()
    let contentView = UIView()
    let topSectionView = UIView()
    let bottomSectionView = UIView()
    let titleLabel = UILabel()
    let subtitleLabel = UILabel()
    let signUpButton = UIButton(type: .system)
    let signInButton = UIButton(type: .system)
    let waveLayer = CAShapeLayer()

    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
    }

    func setupUI() {
        // Dark background to simulate phone frame
        view.backgroundColor = UIColor(red: 0.05, green: 0.05, blue: 0.08, alpha: 1.0)

        // Setup ScrollView
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        contentView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(scrollView)
        scrollView.addSubview(contentView)

        // Top Section (White)
        topSectionView.backgroundColor = UIColor(red: 0.98, green: 0.98, blue: 0.98, alpha: 1.0) // Light off-white
        topSectionView.layer.cornerRadius = 20
        topSectionView.layer.maskedCorners = [.layerMinXMinYCorner, .layerMaxXMinYCorner]
        topSectionView.translatesAutoresizingMaskIntoConstraints = false
        contentView.addSubview(topSectionView)

        // Bottom Section (Hot Pink)
        bottomSectionView.backgroundColor = UIColor(red: 1.0, green: 0.18, blue: 0.45, alpha: 1.0) // Hot pink
        bottomSectionView.layer.cornerRadius = 20
        bottomSectionView.layer.maskedCorners = [.layerMinXMaxYCorner, .layerMaxXMaxYCorner]
        bottomSectionView.translatesAutoresizingMaskIntoConstraints = false
        contentView.addSubview(bottomSectionView)

        // Title
        titleLabel.text = "Get Started"
        titleLabel.font = UIFont.boldSystemFont(ofSize: 36)
        titleLabel.textColor = UIColor(red: 0.15, green: 0.15, blue: 0.2, alpha: 1.0)
        titleLabel.textAlignment = .center
        topSectionView.addSubview(titleLabel)

        // Subtitle
        subtitleLabel.text = "Start with sign up or sign in"
        subtitleLabel.font = UIFont.systemFont(ofSize: 18, weight: .regular)
        subtitleLabel.textColor = UIColor(red: 0.3, green: 0.3, blue: 0.35, alpha: 1.0)
        subtitleLabel.textAlignment = .center
        subtitleLabel.numberOfLines = 0
        topSectionView.addSubview(subtitleLabel)

        // Sign Up Button
        signUpButton.setTitle("SIGN UP", for: .normal)
        signUpButton.backgroundColor = .white
        signUpButton.setTitleColor(UIColor(red: 0.15, green: 0.15, blue: 0.2, alpha: 1.0), for: .normal)
        signUpButton.titleLabel?.font = UIFont.boldSystemFont(ofSize: 18)
        signUpButton.layer.cornerRadius = 15
        signUpButton.layer.shadowColor = UIColor.black.cgColor
        signUpButton.layer.shadowOffset = CGSize(width: 0, height: 4)
        signUpButton.layer.shadowOpacity = 0.1
        signUpButton.layer.shadowRadius = 8
        signUpButton.addTarget(self, action: #selector(signUpButtonTapped), for: .touchUpInside)
        bottomSectionView.addSubview(signUpButton)

        // Sign In Button
        signInButton.setTitle("SIGN IN", for: .normal)
        signInButton.backgroundColor = .white
        signInButton.setTitleColor(UIColor(red: 0.15, green: 0.15, blue: 0.2, alpha: 1.0), for: .normal)
        signInButton.titleLabel?.font = UIFont.boldSystemFont(ofSize: 18)
        signInButton.layer.cornerRadius = 15
        signInButton.layer.shadowColor = UIColor.black.cgColor
        signInButton.layer.shadowOffset = CGSize(width: 0, height: 4)
        signInButton.layer.shadowOpacity = 0.1
        signInButton.layer.shadowRadius = 8
        signInButton.addTarget(self, action: #selector(signInButtonTapped), for: .touchUpInside)
        bottomSectionView.addSubview(signInButton)

        // Add decorative waves to bottom section
        addDecorativeWaves()

        // Layout constraints
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        subtitleLabel.translatesAutoresizingMaskIntoConstraints = false
        signUpButton.translatesAutoresizingMaskIntoConstraints = false
        signInButton.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            // ScrollView constraints
            scrollView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            
            // ContentView constraints
            contentView.topAnchor.constraint(equalTo: scrollView.topAnchor),
            contentView.leadingAnchor.constraint(equalTo: scrollView.leadingAnchor),
            contentView.trailingAnchor.constraint(equalTo: scrollView.trailingAnchor),
            contentView.bottomAnchor.constraint(equalTo: scrollView.bottomAnchor),
            contentView.widthAnchor.constraint(equalTo: scrollView.widthAnchor),
            contentView.heightAnchor.constraint(equalTo: scrollView.heightAnchor),
            
            // Top Section constraints
            topSectionView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 20),
            topSectionView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            topSectionView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
            topSectionView.heightAnchor.constraint(equalTo: contentView.heightAnchor, multiplier: 0.4),
            
            // Bottom Section constraints
            bottomSectionView.topAnchor.constraint(equalTo: topSectionView.bottomAnchor),
            bottomSectionView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            bottomSectionView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
            bottomSectionView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -20),
            
            // Title constraints
            titleLabel.centerXAnchor.constraint(equalTo: topSectionView.centerXAnchor),
            titleLabel.centerYAnchor.constraint(equalTo: topSectionView.centerYAnchor, constant: -20),
            
            // Subtitle constraints
            subtitleLabel.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 16),
            subtitleLabel.leadingAnchor.constraint(equalTo: topSectionView.leadingAnchor, constant: 40),
            subtitleLabel.trailingAnchor.constraint(equalTo: topSectionView.trailingAnchor, constant: -40),
            
            // Sign Up Button constraints
            signUpButton.centerXAnchor.constraint(equalTo: bottomSectionView.centerXAnchor),
            signUpButton.centerYAnchor.constraint(equalTo: bottomSectionView.centerYAnchor, constant: -30),
            signUpButton.widthAnchor.constraint(equalTo: bottomSectionView.widthAnchor, multiplier: 0.8),
            signUpButton.heightAnchor.constraint(equalToConstant: 55),
            
            // Sign In Button constraints
            signInButton.centerXAnchor.constraint(equalTo: bottomSectionView.centerXAnchor),
            signInButton.topAnchor.constraint(equalTo: signUpButton.bottomAnchor, constant: 20),
            signInButton.widthAnchor.constraint(equalTo: bottomSectionView.widthAnchor, multiplier: 0.8),
            signInButton.heightAnchor.constraint(equalToConstant: 55)
        ])
    }
    
    func addDecorativeWaves() {
        // Create wave shapes for decorative effect
        let wavePath1 = UIBezierPath()
        wavePath1.move(to: CGPoint(x: 0, y: bottomSectionView.frame.height * 0.3))
        wavePath1.addCurve(to: CGPoint(x: bottomSectionView.frame.width * 0.5, y: bottomSectionView.frame.height * 0.2),
                          controlPoint1: CGPoint(x: bottomSectionView.frame.width * 0.25, y: bottomSectionView.frame.height * 0.1),
                          controlPoint2: CGPoint(x: bottomSectionView.frame.width * 0.25, y: bottomSectionView.frame.height * 0.3))
        wavePath1.addCurve(to: CGPoint(x: bottomSectionView.frame.width, y: bottomSectionView.frame.height * 0.4),
                          controlPoint1: CGPoint(x: bottomSectionView.frame.width * 0.75, y: bottomSectionView.frame.height * 0.1),
                          controlPoint2: CGPoint(x: bottomSectionView.frame.width * 0.75, y: bottomSectionView.frame.height * 0.5))
        wavePath1.addLine(to: CGPoint(x: bottomSectionView.frame.width, y: bottomSectionView.frame.height))
        wavePath1.addLine(to: CGPoint(x: 0, y: bottomSectionView.frame.height))
        wavePath1.close()
        
        let waveLayer1 = CAShapeLayer()
        waveLayer1.path = wavePath1.cgPath
        waveLayer1.fillColor = UIColor(red: 0.9, green: 0.15, blue: 0.4, alpha: 0.3).cgColor
        
        let wavePath2 = UIBezierPath()
        wavePath2.move(to: CGPoint(x: 0, y: bottomSectionView.frame.height * 0.6))
        wavePath2.addCurve(to: CGPoint(x: bottomSectionView.frame.width * 0.7, y: bottomSectionView.frame.height * 0.5),
                          controlPoint1: CGPoint(x: bottomSectionView.frame.width * 0.3, y: bottomSectionView.frame.height * 0.4),
                          controlPoint2: CGPoint(x: bottomSectionView.frame.width * 0.5, y: bottomSectionView.frame.height * 0.6))
        wavePath2.addCurve(to: CGPoint(x: bottomSectionView.frame.width, y: bottomSectionView.frame.height * 0.7),
                          controlPoint1: CGPoint(x: bottomSectionView.frame.width * 0.8, y: bottomSectionView.frame.height * 0.4),
                          controlPoint2: CGPoint(x: bottomSectionView.frame.width * 0.9, y: bottomSectionView.frame.height * 0.8))
        wavePath2.addLine(to: CGPoint(x: bottomSectionView.frame.width, y: bottomSectionView.frame.height))
        wavePath2.addLine(to: CGPoint(x: 0, y: bottomSectionView.frame.height))
        wavePath2.close()
        
        let waveLayer2 = CAShapeLayer()
        waveLayer2.path = wavePath2.cgPath
        waveLayer2.fillColor = UIColor(red: 0.85, green: 0.12, blue: 0.35, alpha: 0.2).cgColor
        
        bottomSectionView.layer.addSublayer(waveLayer1)
        bottomSectionView.layer.addSublayer(waveLayer2)
    }

    @objc func signUpButtonTapped() {
        // Handle sign up action
        showAlert("Sign Up button tapped!")
    }
    
    @objc func signInButtonTapped() {
        // Handle sign in action
        showAlert("Sign In button tapped!")
    }

    func showAlert(_ message: String) {
        let alert = UIAlertController(title: nil, message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
}
