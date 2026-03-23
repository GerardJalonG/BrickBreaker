//
//  Untitled.swift
//  BrickBreaker
//
//  Created by Dean Martin Garcia on 23/3/26.
//
import SwiftUI

class Paddle: Sprite{
    
    func moveToPoint(_ point:CGPoint){
        withAnimation{
            self.center =  point
        }
    }
}
