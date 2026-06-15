//
//  CGFloat_Operators.swift
//  LiquidGlassTabBar
//
//  Created by Etienne Martin on 2026-06-15.
//


//
//  CGSize+Operators.swift
//  SwiftUIComponents
//
//  Created by Etienne Martin on 2026-04-03.
//

import SwiftUI

extension CGSize {
  static func +(lhs: CGSize, rhs: CGSize) -> CGSize {
    return CGSize(width: lhs.width + rhs.width, height: lhs.height + rhs.height)
  }
}
