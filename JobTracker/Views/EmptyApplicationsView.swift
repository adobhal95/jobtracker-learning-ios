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
        VStack {
            ContentUnavailableView(
                "No Applications",
                systemImage: "briefcase",
                description: Text("Start tracking your job applications.")
            )
            Button("Add Application") {
                onAdd()
            }
        }
    }
}

#Preview {
    EmptyApplicationsView {
        
    }
}
