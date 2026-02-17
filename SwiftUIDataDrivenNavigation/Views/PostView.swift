//
//  PostView.swift
//  SwiftUIDataDrivenNavigation
//
//  Created by Marquavious Draggon on 2/16/26.
//

import SwiftUI

struct PostView: View {

	let id: Int

	var body: some View {
		Text("Post: \(id)")
	}
}

#Preview {
	PostView(id: 12345)
}
