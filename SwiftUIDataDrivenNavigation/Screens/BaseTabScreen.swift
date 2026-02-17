//
//  BaseTabScreen.swift
//  SwiftUIDataDrivenNavigation
//
//  Created by Marquavious Draggon on 2/16/26.
//

import SwiftUI

enum AppTabs: Hashable, CaseIterable {
	case homeFeed
	case profile

	var label: String {
		switch self {
		case .homeFeed: "Home Feed"
		case .profile: "Profile Feed"
		}
	}

	var systemImage: String {
		switch self {
		case .homeFeed: "list.bullet"
		case .profile: "person"
		}
	}

	@ViewBuilder
	var rootView: some View {
		switch self {
		case .homeFeed: HomeFeedScreen()
		case .profile: ProfileScreen()
		}
	}
}

struct BaseTabScreen: View {

	@State private var selectedTab: AppTabs = .homeFeed
	@State private var routes: [AppTabs: NavigationPath] = [:]

	private func binding(for tab: AppTabs) -> Binding<NavigationPath> {
		Binding(
			get: { routes[tab, default: NavigationPath()] },
			set: { routes[tab] = $0 }
		)
	}

	var body: some View {
		TabView(selection: $selectedTab) {
			ForEach(AppTabs.allCases, id: \.self) { tab in
				Tab(tab.label, systemImage: tab.systemImage, value: tab) {
					NavigationStack(path: binding(for: tab)) {
						tab.rootView
							.navigationDestination(for: Routes.self) { route in
								route.destination
							}
							.navigationTitle(tab.label)
					}
				}
			}
		}
		.environment(\.navigate, NavigationAction(action: { route in
			var navigationPath = routes[selectedTab, default: NavigationPath()]
			navigationPath.append(route)
			routes[selectedTab] = navigationPath
		}))
	}
}

#Preview {
	BaseTabScreen()
}
