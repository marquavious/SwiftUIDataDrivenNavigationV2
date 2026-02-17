//
//  NavigationAction.swift
//  SwiftUIDataDrivenNavigation
//
//  Created by Marquavious Draggon on 2/16/26.
//

import Foundation
import SwiftUI

struct NavigationAction {

	typealias NavigationAction = (Routes) -> Void
	let action: NavigationAction

	func callAsFunction(_ route: Routes) {
		action(route)
	}
}

extension EnvironmentValues {
	@Entry var navigate = NavigationAction(action: { _ in })
}
