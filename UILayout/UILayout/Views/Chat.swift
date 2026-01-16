import SwiftUI

struct ChatMessage: Identifiable {
    let id = UUID()
    let text: String
    let isUser: Bool
}

struct Chat: View {
    
    @State private var messageText: String = ""
    @State private var messages: [ChatMessage] = [
        ChatMessage(text: "What are the best practices for securing my personal data?", isUser: true)
    ]
    @State private var ticketsCount: String = "33"
    @State private var isTyping: Bool = true
    
    var body: some View {
        ZStack {
            Color(red: 236/255, green: 241/255, blue: 248/255)
                .ignoresSafeArea()
            
            VStack(spacing: 0) {
                TopView
                
                ScrollView {
                    VStack(spacing: 12) {
                        ForEach(messages) { message in
                            MessageBubble(message: message)
                        }
                        
                        if isTyping {
                            HStack(spacing: 0) {
                                Rectangle()
                                    .frame(width: 10, height: 32)
                                    .clipShape(.rect(cornerRadius: 81))
                                    .foregroundStyle(.blue)
                                
                                Image("bubbles")
                                    .resizable()
                                    .scaledToFit()
                                    .frame(height: 32)
                            }
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .padding(.leading, 12)
                        }
                    }
                    .padding(.horizontal, 16)
                    .padding(.top, 20)
                    .padding(.bottom, 24)
                }
                .defaultScrollAnchor(.bottom)
                
                InputBarView
                    .padding(.horizontal, 16)
                    .padding(.vertical, 12)
            }
        }
    }
    
    private var TopView: some View {
        VStack(spacing: 12) {
            HStack {
                Text("Safety Advisor")
                    .font(.system(size: 24, weight: .regular, design: .rounded))
                    .foregroundStyle(.black)
                
                Spacer()
                
                Button {}
                label: {
                    Image(systemName: "clock")
                        .font(.system(size: 22))
                        .foregroundStyle(.blue)
                }
            }
            .padding(.top, 16)
            
            HStack {
                HStack(spacing: 6) {
                    Text("Tickets: \(ticketsCount)")
                        .font(.system(size: 16, weight: .bold, design: .rounded))
                        .foregroundStyle(.white)
                    
                    Image("ticket")
                }
                .padding(.vertical, 6)
                .padding(.horizontal, 12)
                .background(
                    Capsule()
                        .fill(.blue)
                )
                
                Spacer()
                
                HStack(spacing: 6) {
                    Text("Each request cost")
                        .font(.system(size: 14, weight: .regular, design: .rounded))
                        .foregroundStyle(.gray)
                    
                    Image("ticket")
                        .renderingMode(.template)
                        .foregroundStyle(.black)
                    
                    Text("1 Ticket")
                        .font(.system(size: 14, weight: .regular, design: .rounded))
                        .foregroundStyle(.gray)
                }
            }
        }
        .padding(.horizontal, 16)
    }
    
    private var InputBarView: some View {
        HStack(spacing: 12) {
            TextField("Ask Safety advisor some questions!", text: $messageText)
                .font(.system(size: 16, weight: .regular, design: .rounded))
                .padding(.horizontal, 20)
                .padding(.vertical, 14.5)
                .background(
                    RoundedRectangle(cornerRadius: 40).fill(Color.white)
                )
            
            Button {}
            label: {
                ZStack {
                    Circle()
                        .fill(.blue)
                        .frame(width: 44, height: 44)
                    
                    Image(systemName: "paperplane")
                        .foregroundStyle(.white)
                }
            }
        }
    }
    
}

fileprivate struct MessageBubble: View {
    
    let message: ChatMessage
    
    var body: some View {
        HStack(alignment: .bottom, spacing: 0) {
            if message.isUser {
                HStack(spacing: 0) {
                    Spacer(minLength: 80)
                    
                    Text(message.text)
                        .font(.system(size: 16, weight: .regular, design: .rounded))
                        .foregroundStyle(.black)
                        .padding(12)
                        .background(
                            RoundedRectangle(cornerRadius: 20)
                                .fill(Color.white)
                        )
                        .overlay(alignment: .bottomTrailing) {
                            Rectangle()
                                .frame(width: 10)
                                .clipShape(.rect(cornerRadius: 81))
                                .foregroundStyle(Color(red: 62/255, green: 65/255, blue: 71/255))
                        }
                }
            } else {
                HStack(spacing: 0) {
                    Text(message.text)
                        .font(.system(size: 15, weight: .regular, design: .rounded))
                        .foregroundStyle(.gray)
                        .padding(12)
                        .background(
                            RoundedRectangle(cornerRadius: 20)
                                .fill(Color.white)
                        )
                        .overlay(alignment: .bottomLeading) {
                            Rectangle()
                                .frame(width: 10)
                                .clipShape(.rect(cornerRadius: 81))
                                .foregroundStyle(.blue)
                                .offset(x: -5, y: 1)
                        }
                    
                    Spacer(minLength: 80)
                }
            }
        }
    }
    
}

#Preview {
    Chat()
}
