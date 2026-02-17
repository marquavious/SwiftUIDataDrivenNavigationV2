//
//  ProfileScreen.swift
//  SwiftUIDataDrivenNavigation
//
//  Created by Marquavious Draggon on 2/16/26.
//

import SwiftUI

struct ProfileScreen: View {

	@Environment(\.navigate) private var navigate

	var body: some View {
		Text("Profile View")

		Button("Show Settings") {
			navigate(.profile(.profileSetting))
		}
	}
}

#Preview {
	ProfileScreen()
}
