//
//  TabBarController.swift
//  MatchMoji
//
//  Created by Shreya Rangappagari on 11/03/26.
//

import UIKit

final class TabBarController: UITabBarController {
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        let appearance = UITabBarAppearance()
        appearance.configureWithOpaqueBackground()
        
        appearance.backgroundColor = UIColor(red: 0.85, green: 0.93, blue: 1.0, alpha: 1.0)
        
        tabBar.standardAppearance = appearance
        tabBar.scrollEdgeAppearance = appearance
        
        tabBar.tintColor = .systemBlue
        tabBar.unselectedItemTintColor = .gray
        setupTabs()
    }
}
private extension TabBarController {
    
    func setupTabs() {
        let homeVC = ViewController()
        let homeNav = UINavigationController(rootViewController: homeVC)
        homeNav.tabBarItem = UITabBarItem(
            title: "Home",
            image: UIImage(systemName: "house"),
            tag: 0
        )
        
        let leaderboardVC = LeaderboardViewController()
        leaderboardVC.tabBarItem = UITabBarItem(
            
            title: "Leaderboard",
            image: UIImage(systemName: "list.number"),
            tag: 1
        )
        
        let profileVC = ProfileViewController()
        profileVC.tabBarItem = UITabBarItem(
            
            title: "Profile",
            image: UIImage(systemName: "person"),
            tag: 2
        )
        
        viewControllers = [homeNav, leaderboardVC, profileVC]
        
        //selectedIndex = 1
    }
}
            
            
            
            
            
            
        
    
