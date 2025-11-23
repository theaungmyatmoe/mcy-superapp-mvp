import SwiftUI

struct TalentAppView: View {
    @Binding var talentData: TalentData
    let instanceName: String
    
    var body: some View {
        NavigationStack {
            List {
                ForEach($talentData.talents) { $talent in
                    NavigationLink(destination: TalentDetailView(talent: $talent)) {
                        HStack(spacing: 16) {
                            Image(systemName: talent.imageName)
                                .resizable()
                                .aspectRatio(contentMode: .fit)
                                .frame(width: 50, height: 50)
                                .foregroundStyle(.gray)
                            
                            VStack(alignment: .leading, spacing: 4) {
                                Text(talent.name)
                                    .font(.headline)
                                Text(talent.title)
                                    .font(.subheadline)
                                    .foregroundStyle(.secondary)
                            }
                            
                            Spacer()
                            
                            if let bid = talent.currentBid {
                                VStack(alignment: .trailing) {
                                    Text("Current Bid")
                                        .font(.caption)
                                        .foregroundStyle(.secondary)
                                    Text("$\(bid.amount, specifier: "%.2f")/hr")
                                        .fontWeight(.bold)
                                        .foregroundStyle(.green)
                                }
                            } else {
                                Text("$\(talent.hourlyRate, specifier: "%.2f")/hr")
                                    .font(.subheadline)
                                    .fontWeight(.medium)
                            }
                        }
                        .padding(.vertical, 4)
                    }
                }
            }
            .navigationTitle(instanceName)
        }
    }
}
