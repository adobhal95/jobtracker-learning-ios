//
//  EmptyApplicationsView.swift
//  JobTracker
//
//  Created by abhishek on 30/11/26.
//

import SwiftUI

struct EmptyApplicationsView: View {

    let onAdd: () -> Void

    var body: some View {
        ContentUnavailableView {
            Label("No Applications", systemImage: "briefcase")
        } description: {
            Text("Start tracking your job applications.")
        }actions: {
            Button("Add Application") {
                onAdd()
            }.buttonStyle(.borderedProminent)
        }
    }
}

#Preview {
    EmptyApplicationsView {

    }
}
