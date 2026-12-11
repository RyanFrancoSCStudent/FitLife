//
//  ProfileData.swift
//  FitLife
//
//  Created by Tucker on 2026-12-11.
//

import Foundation

class ProfileData: NSObject {
    var name = ""
    var age = ""
    var height = ""
    var weight = ""
    let profileKeys: NSArray = ["profileName", "profileAge", "profileHeight", "profileWeight"]
    
    
    func saveData() {
        let def = UserDefaults.standard
        let values: NSArray = [name, age, height, weight]
        for i in 0..<profileKeys.count {
            def.set(values[i], forKey: profileKeys[i] as! String)
        }
    }
    
    func loadData() {
        let def = UserDefaults.standard
        name = def.object(forKey: profileKeys[0] as! String) as? String ?? ""
        age = def.object(forKey: profileKeys[1] as! String) as? String ?? ""
        height = def.object(forKey: profileKeys[2] as! String) as? String ?? ""
        weight = def.object(forKey: profileKeys[3] as! String) as? String ?? ""
    }
}
