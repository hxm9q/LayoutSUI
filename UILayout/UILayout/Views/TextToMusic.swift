import SwiftUI

struct TextToMusic: View {
    
    @Environment(\.dismiss) private var dismiss
    @FocusState private var isTextFieldFocused: Bool
    @State private var musicDescription: String = ""
    @State private var selectedMood: String = "Happy"
    @State private var selectedGenre: String = "Electronic"
    @State private var selectedDuration: String = "1 min"
    
    var body: some View {
        ZStack(alignment: .topLeading) {
            LinearGradient(
                stops: [
                    .init(color: Color(red: 11/255, green: 15/255, blue: 26/255), location: 0.0),
                    .init(color: Color(red: 10/255, green: 0/255,   blue: 20/255), location: 0.5),
                    .init(color: Color(red: 21/255, green: 0/255,   blue: 48/255), location: 1.0)
                ],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()
            
            GeometryReader { geometry in
                Image("bg")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 522, height: 478)
                    .position(x: geometry.size.width / 2 + 50, y: 239)
            }
            .ignoresSafeArea()
            .allowsHitTesting(false)
            
            ScrollView {
                VStack(spacing: 24) {
                    TopView
                    
                    MusicTextField
                    
                    StyleSection(
                        title: "Mood",
                        subtitle: "Type or select the mood.",
                        options: ["Happy", "Sad", "Dark", "Epic", "Calm"],
                        selectedOption: $selectedMood
                    )
                    
                    StyleSection(
                        title: "Genre",
                        subtitle: "Type or select the genre.",
                        options: ["Hip-Hop", "Electronic", "Pop", "Ambient"],
                        selectedOption: $selectedGenre
                    )
                    
                    DurationSection
                    
                    GenerateButton
                }
            }
            .padding(.top, 16)
        }
    }
    
    private var TopView: some View {
        HStack {
            Text("Create Music")
                .font(.system(size: 24, weight: .semibold, design: .rounded))
                .foregroundStyle(.black)
            
            Spacer()
            
            Button {}
            label: {
                Image("get_a_pro")
            }
        }
        .padding(.horizontal, 16)
    }
    
    private var MusicTextField: some View {
        ZStack(alignment: .topLeading) {
            RoundedRectangle(cornerRadius: 16)
                .fill(
                    LinearGradient(
                        stops: [
                            .init(color: Color.white.opacity(0.08), location: 0.0),
                            .init(color: Color.white.opacity(0.04), location: 1.0)
                        ],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .overlay(
                    RoundedRectangle(cornerRadius: 16)
                        .stroke(
                            LinearGradient(
                                stops: [
                                    .init(color: Color.white.opacity(0.3), location: 0.0),
                                    .init(color: Color.white.opacity(0.1), location: 1.0)
                                ],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            ),
                            lineWidth: 1
                        )
                )
            
            VStack(alignment: .leading, spacing: 0) {
                if musicDescription.isEmpty {
                    Text("Describe the music you want to create\n(style, instruments, mood, story...)")
                        .font(.system(size: 18, weight: .regular, design: .rounded))
                        .foregroundStyle(Color.white.opacity(0.64))
                        .padding(.top, 16)
                        .padding(.leading, 16)
                        .allowsHitTesting(false)
                }
                
                TextEditor(text: $musicDescription)
                    .font(.system(size: 18, weight: .regular, design: .rounded))
                    .foregroundStyle(Color.white.opacity(0.64))
                    .scrollContentBackground(.hidden)
                    .background(Color.clear)
                    .focused($isTextFieldFocused)
                    .padding(.horizontal, 16)
                    .padding(.vertical, 16)
                
                Button {}
                label: {
                    Image("random_button")
                        .resizable()
                        .scaledToFit()
                }
                .frame(height: 40)
                .padding(16)
            }
        }
        .frame(height: 290)
        .padding(.horizontal, 16)
    }
    
    private var DurationSection: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Duration")
                .font(.system(size: 20, weight: .semibold, design: .rounded))
                .foregroundStyle(.white)
            
            HStack(spacing: 12) {
                Spacer()
                DurationButton(title: "15 s", isSelected: selectedDuration == "15 s") {
                    selectedDuration = "15 s"
                }
                DurationButton(title: "30 s", isSelected: selectedDuration == "30 s") {
                    selectedDuration = "30 s"
                }
                DurationButton(title: "1 min", isSelected: selectedDuration == "1 min") {
                    selectedDuration = "1 min"
                }
                DurationButton(title: "2 min", isSelected: selectedDuration == "2 min") {
                    selectedDuration = "2 min"
                }
                Spacer()
            }
        }
        .padding(.horizontal, 16)
    }
    
    private var GenerateButton: some View {
        Button {}
        label: {
            Text("Generate Music")
                .font(.system(size: 18, weight: .semibold, design: .rounded))
                .foregroundStyle(.white)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 18)
                .background(
                    LinearGradient(
                        stops: [
                            .init(color: Color(red: 138/255, green: 43/255, blue: 226/255), location: 0.0),
                            .init(color: Color(red: 0/255, green: 191/255, blue: 255/255), location: 1.0)
                        ],
                        startPoint: .leading,
                        endPoint: .trailing
                    )
                )
                .clipShape(Capsule())
        }
        .padding(.horizontal, 16)
    }
    
}

fileprivate struct StyleSection: View {
    
    let title: String
    let subtitle: String
    let options: [String]
    @Binding var selectedOption: String
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(title)
                .font(.system(size: 20, weight: .semibold, design: .rounded))
                .foregroundStyle(.white)
            
            VStack(alignment: .leading, spacing: 24) {
                Text(subtitle)
                    .font(.system(size: 16, weight: .regular, design: .rounded))
                    .foregroundStyle(Color.white.opacity(0.64))
                
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 8) {
                        ForEach(options, id: \.self) { option in
                            StyleButton(
                                title: option,
                                isSelected: option == selectedOption
                            ) { selectedOption = option }
                        }
                    }
                }
                
                Button {}
                label: {
                    HStack {
                        Spacer()
                        Image(systemName: "plus")
                            .font(.system(size: 12, weight: .semibold))
                        Text("More Styles")
                            .font(.system(size: 14, weight: .medium, design: .rounded))
                        Spacer()
                    }
                    .foregroundStyle(.white)
                    .padding(.vertical, 14)
                    .background(
                        Capsule()
                            .stroke(Color.white.opacity(0.2), lineWidth: 1)
                    )
                }
            }
            .padding(16)
            .background(
                RoundedRectangle(cornerRadius: 20)
                    .fill(
                        LinearGradient(
                            stops: [
                                .init(color: Color.white.opacity(0.08), location: 0.0),
                                .init(color: Color.white.opacity(0.04), location: 1.0)
                            ],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .overlay(
                        RoundedRectangle(cornerRadius: 20)
                            .stroke(
                                Color.white.opacity(0.12),
                                lineWidth: 1
                            )
                    )
            )
        }
        .padding(.horizontal, 16)
    }
    
}

fileprivate struct StyleButton: View {
    
    let title: String
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.system(size: 14, weight: .medium, design: .rounded))
                .foregroundStyle(isSelected ? Color.black : .white)
                .padding(.horizontal, 20)
                .padding(.vertical, 10)
                .background(
                    Capsule()
                        .fill(isSelected ? .white : Color.white.opacity(0.1))
                        .overlay(
                            Capsule()
                                .stroke(Color.white.opacity(isSelected ? 0 : 0.2), lineWidth: 1)
                        )
                )
        }
    }
    
}

fileprivate struct DurationButton: View {
    
    let title: String
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.system(size: 14, weight: .medium, design: .rounded))
                .foregroundStyle(isSelected ? Color.black : .white)
                .padding(.vertical, 10)
                .frame(maxWidth: .infinity)
                .lineLimit(1)
                .background(
                    Capsule()
                        .fill(isSelected ? .white : Color.white.opacity(0.1))
                        .overlay(
                            Capsule()
                                .stroke(Color.white.opacity(isSelected ? 0 : 0.2), lineWidth: 1)
                        )
                )
        }
    }
    
}

#Preview {
    TextToMusic()
}
