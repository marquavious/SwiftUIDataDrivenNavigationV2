//
//  ProfileView.swift
//  SwiftUIDataDrivenNavigation
//
//  Created by Marquavious Draggon on 2/16/26.
//

import SwiftUI

struct ProfileView: View {

	@Environment(\.navigate) private var navigate

	let id: Int

	var body: some View {
		Text("Profile View")

		Button("Show Settings") {
			navigate(.profile(.profileSetting))
		}
	}
}

#Preview {
	ProfileSettingsView()
}
