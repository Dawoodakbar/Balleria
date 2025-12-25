import SwiftUI

// MARK: - Chat Message Model
struct ChatMessage: Identifiable, Equatable {
    let id = UUID()
    let content: String
    let isUser: Bool
    let timestamp: Date
    
    var formattedTime: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "hh:mm a"
        return formatter.string(from: timestamp).lowercased()
    }
}

// MARK: - Chat With Us View (Entry Point)
struct ChatWithUsView: View {
    @Environment(\.presentationMode) var presentationMode
    @State private var showChat = false
    
    var body: some View {
        VStack(spacing: 0) {
            // Header
            HStack {
                Button(action: { presentationMode.wrappedValue.dismiss() }) {
                    Image(systemName: "chevron.left")
                        .font(.system(size: 18, weight: .semibold))
                        .foregroundColor(AppColors.primary)
                }
                
                Spacer()
                
                Text("Chat With Us")
                    .font(AppFonts.bold(size: 20))
                    .foregroundColor(AppColors.primary)
                
                Spacer()
                
                Spacer().frame(width: 40)
            }
            .padding()
            
            Spacer()
            
            // Bella Avatar
            BellaAvatar(size: 120)
            
            Text("Ask Bella – Your Smart Assistant")
                .font(AppFonts.medium(size: 16))
                .foregroundColor(AppColors.textSecondary)
                .padding(.top, 20)
            
            Spacer()
            
            // Start Conversation Button
            BalleriaButton(title: "Start Conversation", style: .primary) {
                showChat = true
            }
            .padding(.horizontal, 24)
            .padding(.bottom, 40)
        }
        .background(Color.white.ignoresSafeArea())
        .navigationBarHidden(true)
        .fullScreenCover(isPresented: $showChat) {
            ChatView()
        }
    }
}

// MARK: - Chat View (Active Chat)
struct ChatView: View {
    @Environment(\.presentationMode) var presentationMode
    @State private var messageText = ""
    @State private var messages: [ChatMessage] = []
    @State private var isTyping = false
    
    var body: some View {
        VStack(spacing: 0) {
            // Header
            ZStack {
                AppColors.primary.ignoresSafeArea(edges: .top)
                
                HStack {
                    Button(action: { presentationMode.wrappedValue.dismiss() }) {
                        Image(systemName: "chevron.left")
                            .font(.system(size: 18, weight: .semibold))
                            .foregroundColor(.white)
                    }
                    
                    Spacer()
                    
                    Text("Chat")
                        .font(AppFonts.bold(size: 20))
                        .foregroundColor(.white)
                    
                    Spacer()
                    
                    Spacer().frame(width: 40)
                }
                .padding()
            }
            .frame(height: 60)
            
            // Chat Content
            ZStack {
                AppColors.primary.ignoresSafeArea()
                
                VStack {
                    if messages.isEmpty {
                        // Empty State
                        Spacer()
                        
                        BellaAvatar(size: 100)
                        
                        Text("Ask Bella – Your Smart Assistant")
                            .font(AppFonts.medium(size: 16))
                            .foregroundColor(.white.opacity(0.8))
                            .padding(.top, 20)
                        
                        Spacer()
                    } else {
                        // Messages List
                        ScrollViewReader { proxy in
                            ScrollView {
                                VStack(spacing: 15) {
                                    // Bella Avatar at top
                                    BellaAvatar(size: 60)
                                        .padding(.top, 20)
                                        .padding(.bottom, 10)
                                    
                                    ForEach(messages) { message in
                                        ChatBubble(message: message)
                                            .id(message.id)
                                    }
                                    
                                    if isTyping {
                                        TypingIndicator()
                                    }
                                }
                                .padding(.horizontal)
                                .padding(.bottom, 20)
                            }
                            .onChange(of: messages.count) { _ in
                                if let lastMessage = messages.last {
                                    withAnimation {
                                        proxy.scrollTo(lastMessage.id, anchor: .bottom)
                                    }
                                }
                            }
                        }
                    }
                    
                    // Message Input
                    MessageInputView(messageText: $messageText, onSend: sendMessage)
                }
            }
        }
        .navigationBarHidden(true)
    }
    
    private func sendMessage() {
        guard !messageText.trimmingCharacters(in: .whitespaces).isEmpty else { return }
        
        let userMessage = ChatMessage(content: messageText, isUser: true, timestamp: Date())
        messages.append(userMessage)
        let sentText = messageText
        messageText = ""
        
        // Show typing indicator
        isTyping = true
        
        // Simulate Bella response after a delay
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
            isTyping = false
            let response = generateBellaResponse(for: sentText)
            let bellaMessage = ChatMessage(content: response, isUser: false, timestamp: Date())
            messages.append(bellaMessage)
        }
    }
    
    private func generateBellaResponse(for input: String) -> String {
        let lowercased = input.lowercased()
        
        if lowercased.contains("cartridge") || lowercased.contains("fragrance") {
            return "Sure! To replace the fragrance cartridge:\n1. Open the top hatch of the AirCube.\n2. Remove the old cartridge.\n3. Insert a new one until it clicks.\nDon't forget to log the task as completed in the maintenance section!"
        } else if lowercased.contains("battery") {
            return "To replace the battery:\n1. Turn off the device.\n2. Open the battery compartment.\n3. Remove old batteries and insert new ones.\n4. Log the replacement in the app!"
        } else if lowercased.contains("clean") {
            return "For cleaning:\n1. Use a soft, damp cloth.\n2. Wipe the exterior surfaces.\n3. Avoid getting moisture in openings.\n4. Mark as cleaned in the app when done!"
        } else if lowercased.contains("thank") {
            return "You're very welcome! Let me know if you need help with anything else. Have a productive day!"
        } else if lowercased.contains("hello") || lowercased.contains("hi") {
            return "Hello! I'm Bella, your smart assistant. How can I help you today?"
        } else {
            return "I'm here to help! You can ask me about:\n• Device maintenance\n• Cartridge replacement\n• Battery replacement\n• Cleaning procedures\n• App features"
        }
    }
}

// MARK: - Bella Avatar
struct BellaAvatar: View {
    let size: CGFloat
    
    var body: some View {
        ZStack {
            // Lightning bolt with sparkles icon (custom representation)
            Image(systemName: "bolt.fill")
                .font(.system(size: size * 0.4))
                .foregroundColor(AppColors.primary.opacity(0.7))
            
            // Sparkle decorations
            Image(systemName: "sparkle")
                .font(.system(size: size * 0.15))
                .foregroundColor(AppColors.primary.opacity(0.5))
                .offset(x: size * 0.25, y: -size * 0.15)
            
            Image(systemName: "sparkle")
                .font(.system(size: size * 0.1))
                .foregroundColor(AppColors.primary.opacity(0.5))
                .offset(x: -size * 0.2, y: size * 0.2)
        }
        .frame(width: size, height: size)
    }
}

// MARK: - Chat Bubble
struct ChatBubble: View {
    let message: ChatMessage
    
    var body: some View {
        HStack(alignment: .top, spacing: 8) {
            if !message.isUser {
                // Bella avatar for bot messages
                ZStack {
                    Circle()
                        .fill(Color.white)
                        .frame(width: 30, height: 30)
                    
                    Image(systemName: "bolt.fill")
                        .font(.system(size: 14))
                        .foregroundColor(AppColors.primary)
                }
            }
            
            VStack(alignment: message.isUser ? .trailing : .leading, spacing: 4) {
                Text(message.content)
                    .font(AppFonts.regular(size: 14))
                    .foregroundColor(message.isUser ? .white : .black)
                    .padding(.horizontal, 16)
                    .padding(.vertical, 12)
                    .background(message.isUser ? AppColors.primary.opacity(0.8) : Color.white)
                    .cornerRadius(18)
                
                Text(message.formattedTime)
                    .font(AppFonts.regular(size: 10))
                    .foregroundColor(.white.opacity(0.6))
            }
            .frame(maxWidth: UIScreen.main.bounds.width * 0.7, alignment: message.isUser ? .trailing : .leading)
            
            if message.isUser {
                Spacer().frame(width: 30)
            }
        }
        .frame(maxWidth: .infinity, alignment: message.isUser ? .trailing : .leading)
    }
}

// MARK: - Typing Indicator
struct TypingIndicator: View {
    @State private var animationOffset: CGFloat = 0
    
    var body: some View {
        HStack(alignment: .top, spacing: 8) {
            ZStack {
                Circle()
                    .fill(Color.white)
                    .frame(width: 30, height: 30)
                
                Image(systemName: "bolt.fill")
                    .font(.system(size: 14))
                    .foregroundColor(AppColors.primary)
            }
            
            HStack(spacing: 4) {
                ForEach(0..<3, id: \.self) { index in
                    Circle()
                        .fill(Color.gray)
                        .frame(width: 8, height: 8)
                        .offset(y: animationOffset)
                        .animation(
                            Animation.easeInOut(duration: 0.5)
                                .repeatForever()
                                .delay(Double(index) * 0.15),
                            value: animationOffset
                        )
                }
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 12)
            .background(Color.white)
            .cornerRadius(18)
            
            Spacer()
        }
        .onAppear {
            animationOffset = -5
        }
    }
}

// MARK: - Message Input View
struct MessageInputView: View {
    @Binding var messageText: String
    var onSend: () -> Void
    
    var body: some View {
        HStack(spacing: 12) {
            TextField("Type Your Message Here...", text: $messageText)
                .font(AppFonts.regular(size: 14))
                .padding(.horizontal, 16)
                .padding(.vertical, 12)
                .background(Color.white)
                .cornerRadius(25)
            
            Button(action: onSend) {
                Image(systemName: "paperplane.fill")
                    .font(.system(size: 18))
                    .foregroundColor(AppColors.primary)
                    .padding(12)
                    .background(Color.white)
                    .clipShape(Circle())
            }
        }
        .padding(.horizontal)
        .padding(.vertical, 12)
        .background(Color.white.opacity(0.1))
    }
}

// MARK: - Floating Chat Button (for Dashboard)
struct FloatingChatButton: View {
    var action: () -> Void
    
    var body: some View {
        Button(action: action) {
            ZStack {
                Circle()
                    .fill(AppColors.primary)
                    .frame(width: 56, height: 56)
                    .shadow(color: AppColors.primary.opacity(0.4), radius: 8, x: 0, y: 4)
                
                // Bella icon
                Image(systemName: "bolt.fill")
                    .font(.system(size: 22))
                    .foregroundColor(.white)
            }
        }
    }
}

#Preview("Chat With Us") {
    ChatWithUsView()
}

#Preview("Chat") {
    ChatView()
}
