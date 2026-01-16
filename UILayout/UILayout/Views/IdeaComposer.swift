import SwiftUI

struct IdeaComposer: View {
    
    @Environment(\.dismiss) private var dismiss
    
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
                    
                    TitleSection
                    
                    MusicPlayerCard()
                    
                    BottomButtons
                }
            }
            .padding(.top, 16)
        }
    }
    
    private var TopView: some View {
        HStack {
            Text("Idea Composer")
                .font(.system(size: 24, weight: .semibold, design: .rounded))
                .foregroundStyle(.black)
            
            Spacer()
            
            Button {}
            label: {
                ZStack {
                    Circle()
                        .fill(.white.opacity(0.15))
                        .frame(width: 40, height: 40)
                    
                    Image(systemName: "info.circle")
                        .font(.system(size: 20))
                        .foregroundStyle(.white.opacity(0.9))
                }
            }
        }
        .padding(.horizontal, 16)
    }
    
    private var TitleSection: some View {
        VStack(spacing: 0) {
            Text("Your")
                .font(.system(size: 48, weight: .bold, design: .rounded))
                .foregroundStyle(.white.opacity(0.8))
            
            Text("Generated")
                .font(.system(size: 48, weight: .bold, design: .rounded))
                .foregroundStyle(.white.opacity(0.8))
            
            Text("Track is Ready")
                .font(.system(size: 48, weight: .bold, design: .rounded))
                .foregroundStyle(.white)
                .background {
                    RoundedRectangle(cornerRadius: 16, style: .continuous)
                        .fill(
                            LinearGradient(
                                colors: [
                                    Color(red: 162/255, green: 0/255,   blue: 255/255),
                                    Color(red: 0/255,   green: 246/255, blue: 255/255),
                                ],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                        .blur(radius: 20)
                        .opacity(0.4)
                }
            
            Text("Enjoy your AI-generated music.")
                .font(.system(size: 16, weight: .regular, design: .rounded))
                .foregroundStyle(.white.opacity(0.8))
                .padding(.top, 24)
        }
    }
    
    private var BottomButtons: some View {
        HStack(spacing: 8) {
            Button {}
            label: {
                Text("Regenerate")
                    .font(.system(size: 18, weight: .semibold, design: .rounded))
                    .foregroundStyle(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 16)
                    .background(
                        RoundedRectangle(cornerRadius: 28)
                            .stroke(.white.opacity(0.12), lineWidth: 1.5)
                    )
            }
            
            Button {}
            label: {
                Text("Add to Library")
                    .font(.system(size: 16, weight: .semibold, design: .rounded))
                    .foregroundStyle(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 16)
                    .background(
                        RoundedRectangle(cornerRadius: 28)
                            .fill(
                                LinearGradient(
                                    colors: [.purple, .cyan],
                                    startPoint: .leading,
                                    endPoint: .trailing
                                )
                            )
                    )
            }
        }
        .padding(.horizontal, 16)
        .padding(.bottom, 20)
    }
    
}

fileprivate struct MusicPlayerCard: View {
    
    @State private var playbackSpeed: String = "1x"
    
    var body: some View {
        VStack(spacing: 0) {
            SongView
            
            WaveformView()
                .frame(height: 60)
                .padding(.horizontal, 16)
            
            HStack {
                Text("00:35")
                    .font(.system(size: 12, weight: .regular, design: .rounded))
                    .foregroundStyle(.white.opacity(0.5))
                
                Spacer()
                
                Text("01:00")
                    .font(.system(size: 12, weight: .regular, design: .rounded))
                    .foregroundStyle(.white.opacity(0.5))
            }
            .padding(.horizontal, 16)
            .padding(.top, 8)
            
            HStack(spacing: 72.5) {
                Button {}
                label: {
                    Text(playbackSpeed)
                        .font(.system(size: 14, weight: .medium, design: .rounded))
                        .foregroundStyle(.white)
                }
                
                PlaybackView
                
                Button {}
                label: {
                    Image(systemName: "slider.vertical.3")
                        .font(.system(size: 24))
                        .foregroundStyle(.white)
                }
            }
            .padding(.vertical, 8)
            
            HStack(spacing: 8) {
                Button {}
                label: {
                    HStack {
                        Text("Save")
                            .font(.system(size: 16, weight: .medium, design: .rounded))
                        Image(systemName: "bookmark")
                    }
                    .foregroundStyle(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 12)
                    .background(
                        RoundedRectangle(cornerRadius: 28)
                            .stroke(.white.opacity(0.12), lineWidth: 1.5)
                    )
                }
                
                Button {}
                label: {
                    HStack {
                        Text("Download")
                            .font(.system(size: 16, weight: .medium, design: .rounded))
                        Image(systemName: "arrow.down.circle")
                    }
                    .foregroundStyle(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 12)
                    .background(
                        RoundedRectangle(cornerRadius: 28)
                            .stroke(.white.opacity(0.12), lineWidth: 1.5)
                    )
                }
            }
            .padding(16)
        }
        .background(
            ZStack {
                RoundedRectangle(cornerRadius: 24)
                    .fill(
                        LinearGradient(
                            colors: [
                                Color(red: 162/255, green: 0/255, blue: 255/255).opacity(0.16),
                                Color(red: 0/255, green: 246/255, blue: 255/255).opacity(0.16)
                            ],
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                    )
                
                RoundedRectangle(cornerRadius: 24)
                    .strokeBorder(
                        LinearGradient(
                            stops: [
                                .init(color: .white.opacity(0.04), location: 0.0),
                                .init(color: Color(red: 162/255, green: 0/255, blue: 255/255).opacity(0.6), location: 0.5),
                                .init(color: Color(red: 0/255, green: 246/255, blue: 255/255).opacity(0.6), location: 1.0)
                            ],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        ),
                        lineWidth: 2
                    )
            }
        )
        .padding(.horizontal, 16)
    }
    
    private var SongView: some View {
        HStack(spacing: 12) {
            ZStack {
                Image("album_cover")
                    .overlay(
                        RoundedRectangle(cornerRadius: 20)
                            .stroke(
                                Color.white.opacity(0.12),
                                lineWidth: 1
                            )
                    )
            }
            
            VStack(alignment: .leading, spacing: 4) {
                Text("Soft piano & rain")
                    .font(.system(size: 16, weight: .medium, design: .rounded))
                    .foregroundStyle(.white)
                
                Text("AI-Generated Track")
                    .font(.system(size: 13, weight: .regular, design: .rounded))
                    .foregroundStyle(.white.opacity(0.64))
            }
            
            Spacer()
            
            Text("Electronic")
                .font(.system(size: 12, weight: .medium, design: .rounded))
                .foregroundStyle(.white)
                .padding(.horizontal, 12)
                .padding(.vertical, 8)
                .background(
                    Capsule()
                        .fill(
                            LinearGradient(
                                stops: [
                                    .init(color: Color(red: 162/255, green: 0/255, blue: 255/255), location: 0.0),
                                    .init(color: Color(red: 0/255, green: 246/255,   blue: 255/255), location: 1.0)
                                ],
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )
                        .opacity(0.3)
                )
        }
        .padding(16)
    }
    
    private var PlaybackView: some View {
        HStack(spacing: 12) {
            Button {
            } label: {
                Image(systemName: "gobackward.15")
                    .font(.system(size: 24))
                    .foregroundStyle(.white)
            }
            
            Button {}
            label: {
                Image("playback_button")
            }
            
            Button {}
            label: {
                Image(systemName: "goforward.15")
                    .font(.system(size: 24))
                    .foregroundStyle(.white)
            }
        }
    }
    
}

fileprivate struct WaveformView: View {
    
    var body: some View {
        HStack(alignment: .center, spacing: 6) {
            ForEach(0..<40) { index in
                RoundedRectangle(cornerRadius: 4)
                    .fill(
                        index < 22 ?
                        LinearGradient(
                            colors: [
                                Color(red: 162/255, green: 0/255, blue: 255/255),
                                Color(red: 0/255, green: 246/255, blue: 255/255)
                            ],
                            startPoint: .top,
                            endPoint: .bottom
                        ) :
                            LinearGradient(
                                colors: [.white.opacity(0.25), .white.opacity(0.15)],
                                startPoint: .top,
                                endPoint: .bottom
                            )
                    )
                    .frame(width: 2, height: CGFloat.random(in: 10...50))
            }
        }
    }
    
}

#Preview {
    IdeaComposer()
}
