import SwiftUI

struct MainTabView: View {
    @EnvironmentObject private var store: PlannerStore

    var body: some View {
        VStack(spacing: 0) {
            DateStripView()
                .padding(.top, 8)
                .background(.ultraThinMaterial)

            TabView {
                OverviewView()
                    .tabItem {
                        Label("Overview", systemImage: "rectangle.grid.2x2")
                    }

                ForEach(PlannerSection.allCases) { section in
                    SectionDetailView(section: section)
                        .tabItem {
                            Label(section.rawValue, systemImage: section.systemImage)
                        }
                }

                WellnessFinanceView()
                    .tabItem {
                        Label("Wellness", systemImage: "heart.text.square")
                    }
            }
        }
    }
}
