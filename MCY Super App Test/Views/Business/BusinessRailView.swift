import SwiftUI

struct BusinessRailView: View {
    @Binding var selectedBusiness: Business?
    let businesses: [Business]
    let onAddBusiness: () -> Void
    
    var body: some View {
        ScrollView(.vertical, showsIndicators: false) {
            VStack(spacing: 12) {
                ForEach(businesses) { business in
                    Button(action: {
                        withAnimation(.snappy) {
                            selectedBusiness = business
                        }
                    }) {
                        Image(systemName: business.icon)
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                            .frame(width: 28, height: 28)
                            .padding(12)
                            .background(
                                RoundedRectangle(cornerRadius: selectedBusiness?.id == business.id ? 16 : 26)
                                    .fill(selectedBusiness?.id == business.id ? Color.blue : Color(uiColor: .secondarySystemBackground))
                            )
                            .foregroundStyle(selectedBusiness?.id == business.id ? .white : .primary)
                            .overlay(
                                RoundedRectangle(cornerRadius: selectedBusiness?.id == business.id ? 16 : 26)
                                    .stroke(Color.blue.opacity(0.3), lineWidth: 1)
                            )
                    }
                    .buttonStyle(.plain)
                }
                
                // Add Business Button
                Button(action: onAddBusiness) {
                    Image(systemName: "plus")
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(width: 24, height: 24)
                        .padding(14)
                        .background(
                            Circle()
                                .fill(Color.green.opacity(0.1))
                        )
                        .foregroundStyle(.green)
                        .overlay(
                            Circle()
                                .stroke(Color.green.opacity(0.3), lineWidth: 1)
                        )
                }
                .padding(.top, 8)
            }
            .padding(.vertical)
            .padding(.horizontal, 12)
        }
        .background(Color(uiColor: .systemGroupedBackground))
        .frame(width: 72)
    }
}

#Preview {
    BusinessRailView(
        selectedBusiness: .constant(Business.mockData[0]),
        businesses: Business.mockData,
        onAddBusiness: {}
    )
}
