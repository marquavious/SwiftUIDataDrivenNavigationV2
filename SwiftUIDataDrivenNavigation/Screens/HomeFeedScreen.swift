//
//  HomeFeedScreen.swift
//  SwiftUIDataDrivenNavigation
//
//  Created by Marquavious Draggon on 2/16/26.
//

import SwiftUI

struct HomeFeedScreen: View {

	@Environment(\.navigate) private var navigate

	var body: some View {
		Text("Home Feed")

		Button("Navigate to Profile View") {
			navigate(.profile(.profile(2334)))
		}
	}
}

#Preview {
	HomeFeedScreen()
}
