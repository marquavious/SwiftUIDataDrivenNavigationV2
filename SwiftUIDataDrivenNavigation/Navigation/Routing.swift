//
//  Routes.swift
//  SwiftUIDataDrivenNavigation
//
//  Created by Marquavious Draggon on 2/16/26.
//

import SwiftUI

enum Routes: Hashable {
	case homeFeed(HomeFeedRoutes)
	case profile(ProfileRoutes)

	@ViewBuilder
	var destination: some View {
		switch self {
		case .homeFeed(let route):
			route.destination
		case .profile(let route):
			route.destination
		}
	}
}

enum HomeFeedRoutes: Hashable {
	case post(id: Int)

	@ViewBuilder
	var destination: some View {
		switch self {
		case .post(id: let id):
			Text("Post \(id)")
		}
	}
}

enum ProfileRoutes: Hashable {
	case profile(Int)
	case profileSetting

	@ViewBuilder
	var destination: some View {
		switch self {
		case .profile(let id):
			ProfileView(id: id)
		case .profileSetting:
			ProfileSettingsView()
		}
	}
}
