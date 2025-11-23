import SwiftUI

struct ChatAppView: View {
    @Binding var chatData: ChatData
    let instanceName: String
    @State private var selectedChannel: Channel?
    
    var body: some View {
        NavigationSplitView {
            List(selection: $selectedChannel) {
                ForEach(chatData.channels) { channel in
                    NavigationLink(value: channel) {
                        Text("# \(channel.name)")
                    }
                }
            }
            .navigationTitle(instanceName)
        } detail: {
            if let channel = selectedChannel {
                // Find binding for selected channel
                if let index = chatData.channels.firstIndex(where: { $0.id == channel.id }) {
                    ChannelView(channel: $chatData.channels[index])
                }
            } else {
                ContentUnavailableView("Select a Channel", systemImage: "bubble.left.and.bubble.right")
            }
        }
        .onAppear {
            if selectedChannel == nil {
                selectedChannel = chatData.channels.first
            }
        }
    }
}

struct ChannelView: View {
    @Binding var channel: Channel
    @State private var newMessageText = ""
    
    var body: some View {
        VStack {
            ScrollView {
                LazyVStack(alignment: .leading, spacing: 12) {
                    ForEach(channel.messages) { message in
                        HStack(alignment: .top) {
                            Circle()
                                .fill(Color.gray.opacity(0.3))
                                .frame(width: 32, height: 32)
                                .overlay(Text(message.senderName.prefix(1)).font(.caption))
                            
                            VStack(alignment: .leading, spacing: 4) {
                                HStack {
                                    Text(message.senderName)
                                        .fontWeight(.bold)
                                        .font(.caption)
                                    
                                    Text(message.timestamp, style: .time)
                                        .font(.caption2)
                                        .foregroundStyle(.secondary)
                                }
                                
                                Text(message.text)
                                    .font(.body)
                            }
                        }
                        .padding(.horizontal)
                    }
                }
                .padding(.vertical)
            }
            
            Divider()
            
            HStack {
                TextField("Message #\(channel.name)", text: $newMessageText)
                    .textFieldStyle(.roundedBorder)
                
                Button {
                    sendMessage()
                } label: {
                    Image(systemName: "arrow.up.circle.fill")
                        .font(.title2)
                }
                .disabled(newMessageText.isEmpty)
            }
            .padding()
        }
        .navigationTitle("# \(channel.name)")
        .navigationBarTitleDisplayMode(.inline)
    }
    
    func sendMessage() {
        guard !newMessageText.isEmpty else { return }
        let newMessage = Message(text: newMessageText, senderId: "user", senderName: "You", timestamp: Date())
        channel.messages.append(newMessage)
        newMessageText = ""
    }
}
