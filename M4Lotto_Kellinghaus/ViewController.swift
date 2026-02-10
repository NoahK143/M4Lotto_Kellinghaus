//
//  ViewController.swift
//  M4Lotto_Kellinghaus
//
//  Created by Kellinghaus, Noah M. on 2/10/26.
//

import UIKit

class ViewController: UIViewController {

    @IBOutlet weak var numLabel1: UILabel!
    @IBOutlet weak var numLabel2: UILabel!
    @IBOutlet weak var numLabel3: UILabel!
    @IBOutlet weak var numLabel4: UILabel!
    @IBOutlet weak var numLabel5: UILabel!
    @IBOutlet weak var numLabel6: UILabel!
    @IBOutlet weak var numLabel7: UILabel!
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        /*
        /*
         1-10: red
         11-20: green
         21-30;blue
         31-40:yrllow
         41-50:green
         Bonus: purple
         */

        */
        
        
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
        let labels = [numLabel1!,numLabel2!,numLabel3!,numLabel4!,numLabel5!,numLabel6!,numLabel7!]
        
        var nums = [Int]()
        while nums.count < labels.count {
            let rndNum = Int.random(in:1...45)
            if !nums.contains(rndNum) {
                nums.append(rndNum)
            }
        }
        let sortedNums = nums.sorted()
//        nums.sorted(by: >) //descending order



        for (index,label) in labels.enumerated(){
            label.layer.cornerRadius = label.bounds.width / 2
            label.clipsToBounds = true
            
            label.text = "\(sortedNums[index])"

            
            switch sortedNums[index]{
            case 1...10:
                label.backgroundColor = .red
                label.textColor = .black
            case 11...20:
                label.backgroundColor = .blue
                label.textColor = .black
            case 21...30:
                label.backgroundColor = .green
                label.textColor = .black
            case 31...40:
                label.backgroundColor = .yellow
                label.textColor = .black
            case 41...50:
                label.backgroundColor = .green
                label.textColor = .black
            default:
                break
            }
            numLabel7.backgroundColor = .purple
            numLabel7.textColor = .white
            
        }
        
        
//          numLabel1.layer.cornerRadius =
//          numLabel1.bounds.width / 2
 //         numLabel1.clipsToBounds = true
//shift+ctrl+click
        
    }

}

