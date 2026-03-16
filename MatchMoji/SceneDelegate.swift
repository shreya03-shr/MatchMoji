//
//  SceneDelegate.swift
//  MatchMoji
//
//  Created by Shreya Rangappagari on 10/03/26.
//

import UIKit

final class SceneDelegate: UIResponder, UIWindowSceneDelegate {

    var window: UIWindow?
    
    internal func scene(_ scene: UIScene,
                   willConnectTo session: UISceneSession,
                   options connectionOptions: UIScene.ConnectionOptions) {

            guard let windowScene = (scene as? UIWindowScene) else { return }

            window = UIWindow(windowScene: windowScene)

            let tabBarController = TabBarController()

            window?.rootViewController = tabBarController
            window?.makeKeyAndVisible()
        }

}
