import SwiftUI

struct TalentDetailView: View {
    @Binding var talent: Talent
    @State private var showBidSheet = false
    @State private var bidAmount = ""
    @State private var companyName = ""
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                // Header
                HStack(spacing: 20) {
                    Image(systemName: talent.imageName)
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(width: 80, height: 80)
                        .foregroundStyle(.gray)
                    
                    VStack(alignment: .leading) {
                        Text(talent.name)
                            .font(.title)
                            .fontWeight(.bold)
                        Text(talent.title)
                            .font(.title3)
                            .foregroundStyle(.secondary)
                    }
                }
                .padding(.horizontal)
                
                Divider()
                
                // Bio
                VStack(alignment: .leading, spacing: 8) {
                    Text("About")
                        .font(.headline)
                    Text(talent.bio)
                        .font(.body)
                        .foregroundStyle(.secondary)
                }
                .padding(.horizontal)
                
                // Skills
                VStack(alignment: .leading, spacing: 8) {
                    Text("Skills")
                        .font(.headline)
                    FlowLayout(spacing: 8) {
                        ForEach(talent.skills, id: \.self) { skill in
                            Text(skill)
                                .font(.caption)
                                .fontWeight(.medium)
                                .padding(.horizontal, 12)
                                .padding(.vertical, 6)
                                .background(Color.blue.opacity(0.1))
                                .foregroundStyle(.blue)
                                .clipShape(Capsule())
                        }
                    }
                }
                .padding(.horizontal)
                
                // Experience
                HStack {
                    VStack(alignment: .leading) {
                        Text("Experience")
                            .font(.headline)
                        Text(talent.experience)
                            .foregroundStyle(.secondary)
                    }
                    Spacer()
                    VStack(alignment: .trailing) {
                        Text("Hourly Rate")
                            .font(.headline)
                        Text("$\(talent.hourlyRate, specifier: "%.2f")")
                            .foregroundStyle(.secondary)
                    }
                }
                .padding(.horizontal)
                
                // Current Bid
                VStack(alignment: .leading, spacing: 8) {
                    Text("Current Highest Bid")
                        .font(.headline)
                    
                    if let bid = talent.currentBid {
                        HStack {
                            VStack(alignment: .leading) {
                                Text("$\(bid.amount, specifier: "%.2f")/hr")
                                    .font(.title2)
                                    .fontWeight(.bold)
                                    .foregroundStyle(.green)
                                Text("by \(bid.companyName)")
                                    .font(.caption)
                                    .foregroundStyle(.secondary)
                            }
                            Spacer()
                            Text(bid.timestamp.formatted(date: .abbreviated, time: .shortened))
                                .font(.caption)
                                .foregroundStyle(.secondary)
                        }
                        .padding()
                        .background(Color(uiColor: .secondarySystemBackground))
                        .cornerRadius(12)
                    } else {
                        Text("No bids yet. Be the first!")
                            .foregroundStyle(.secondary)
                            .padding()
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .background(Color(uiColor: .secondarySystemBackground))
                            .cornerRadius(12)
                    }
                }
                .padding(.horizontal)
                
                Spacer()
                
                // Bid Button
                Button(action: {
                    showBidSheet = true
                }) {
                    Text("Place Bid")
                        .font(.headline)
                        .foregroundStyle(.white)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue)
                        .cornerRadius(16)
                }
                .padding()
            }
            .padding(.vertical)
        }
        .navigationTitle("Talent Profile")
        .sheet(isPresented: $showBidSheet) {
            NavigationStack {
                Form {
                    Section("Your Bid") {
                        TextField("Amount ($/hr)", text: $bidAmount)
                            .keyboardType(.decimalPad)
                        TextField("Company Name", text: $companyName)
                    }
                    
                    if let amount = Double(bidAmount), let current = talent.currentBid?.amount, amount <= current {
                        Text("Bid must be higher than current bid ($\(current, specifier: "%.2f"))")
                            .foregroundStyle(.red)
                            .font(.caption)
                    }
                }
                .navigationTitle("Place Bid")
                .toolbar {
                    ToolbarItem(placement: .cancellationAction) {
                        Button("Cancel") {
                            showBidSheet = false
                        }
                    }
                    ToolbarItem(placement: .confirmationAction) {
                        Button("Place Bid") {
                            if let amount = Double(bidAmount) {
                                let newBid = Bid(amount: amount, companyName: companyName)
                                talent.currentBid = newBid
                                showBidSheet = false
                            }
                        }
                        .disabled(bidAmount.isEmpty || companyName.isEmpty || (Double(bidAmount) ?? 0) <= (talent.currentBid?.amount ?? 0))
                    }
                }
            }
            .presentationDetents([.medium])
        }
    }
}

// Helper for Flow Layout
struct FlowLayout: Layout {
    var spacing: CGFloat = 8
    
    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) -> CGSize {
        let rows = computeRows(proposal: proposal, subviews: subviews)
        let height = rows.last?.maxY ?? 0
        return CGSize(width: proposal.width ?? 0, height: height)
    }
    
    func placeSubviews(in bounds: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) {
        let rows = computeRows(proposal: proposal, subviews: subviews)
        for row in rows {
            for element in row.elements {
                element.subview.place(at: CGPoint(x: bounds.minX + element.x, y: bounds.minY + element.y), proposal: .unspecified)
            }
        }
    }
    
    struct Row {
        var elements: [Element] = []
        var y: CGFloat = 0
        var height: CGFloat = 0
        
        var maxY: CGFloat { y + height }
    }
    
    struct Element {
        var subview: LayoutSubview
        var x: CGFloat
        var y: CGFloat
    }
    
    func computeRows(proposal: ProposedViewSize, subviews: Subviews) -> [Row] {
        var rows: [Row] = []
        var currentRow = Row()
        var x: CGFloat = 0
        var y: CGFloat = 0
        let maxWidth = proposal.width ?? 0
        
        for subview in subviews {
            let size = subview.sizeThatFits(.unspecified)
            
            if x + size.width > maxWidth && !currentRow.elements.isEmpty {
                currentRow.y = y
                rows.append(currentRow)
                y += currentRow.height + spacing
                x = 0
                currentRow = Row()
            }
            
            currentRow.elements.append(Element(subview: subview, x: x, y: y))
            currentRow.height = max(currentRow.height, size.height)
            x += size.width + spacing
        }
        
        if !currentRow.elements.isEmpty {
            currentRow.y = y
            rows.append(currentRow)
        }
        
        return rows
    }
}
