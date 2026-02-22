import SwiftUI

struct DateStripView: View {
    @EnvironmentObject private var store: PlannerStore
    private let calendar = Calendar.current

    var body: some View {
        ScrollViewReader { proxy in
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 10) {
                    ForEach(store.dateStrip, id: \.self) { date in
                        let isSelected = calendar.isDate(date, inSameDayAs: store.selectedDate)

                        Button {
                            withAnimation { store.select(date: date) }
                        } label: {
                            VStack(spacing: 4) {
                                Text(date, format: .dateTime.weekday(.abbreviated))
                                    .font(.caption)
                                Text(date, format: .dateTime.day())
                                    .font(.headline)
                                Text(date, format: .dateTime.month(.abbreviated))
                                    .font(.caption2)
                            }
                            .frame(width: 62, height: 70)
                            .background(isSelected ? Color.blue : Color.gray.opacity(0.18))
                            .foregroundStyle(isSelected ? .white : .primary)
                            .clipShape(RoundedRectangle(cornerRadius: 12))
                        }
                        .id(date)
                    }
                }
                .padding(.horizontal)
            }
            .onAppear {
                proxy.scrollTo(store.selectedDate, anchor: .center)
            }
        }
        .padding(.bottom, 8)
    }
}
