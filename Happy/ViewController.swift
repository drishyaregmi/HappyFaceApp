//
//  ViewController.swift
//  Happy
//
//  Created by Regmi, Drishya on 7/1/25.
//

import UIKit

class ViewController: UIViewController, FaceViewDataSource {
    func smilinessForHappiness(_ faceView: FaceView) -> Double? {
        return Double(happiness - 50) / 50
    }
    
    
    var happiness: Int = 0 {   //initial value
        didSet {
            happiness = min(100, max(0, happiness))
            faceView.setNeedsDisplay()
        }
    }
    
    @IBOutlet var faceView: FaceView! {
        didSet{
            self.faceView.dataSource = self     //put here instead of viewdidload so it uses it everytime and not only one time
            faceView.addGestureRecognizer(UIPinchGestureRecognizer(target: faceView, action: Selector("scaleFace:"))) //controller sends view this order
        }
    }
    
    @IBAction func chnageColor(_ sender: UITapGestureRecognizer) {
        switch sender.state {
        case .ended:
            fallthrough
        case .changed:
            if faceView.color == .red {
                faceView.color = .green
            }else if faceView.color == .green {
                faceView.color = .blue
            }else{
                faceView.color = .red
            }
            
        default:
            break
        }
    }
    
    
    @IBAction func changeHappiness(_ sender: UIPanGestureRecognizer) {
        
        switch sender.state {
        case . ended:
            fallthrough
        case .changed:
            let translation = sender.translation(in: faceView)
            let happinessChange = -Int(translation.y) / 4
            happiness += happinessChange
            sender.setTranslation(CGPoint.zero, in: faceView)
                
        default:
            break
    
        }
    }
    

}

//target actions thru gesture recognizer
//set a property observer to draw the screen
//implemented protocols
//protol tha only has a class that conforms to it
