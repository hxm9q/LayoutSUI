import SwiftUI

struct PayWall: View {
    
    @Environment(\.dismiss) private var dismiss
    @State private var selectedPlan: Int = 2
    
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
                    
                    PlanView
                    
                    BottomView
                }
            }
        }
        .navigationBarBackButtonHidden(true)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button {
                    dismiss()
                } label: {
                    Image(systemName: "xmark")
                        .font(.system(size: 12, weight: .medium))
                        .foregroundColor(.white.opacity(0.9))
                }
                .buttonStyle(.plain)
            }
        }
    }
    
    private var TopView: some View {
        VStack(spacing: 0) {
            Text("Unlock Full")
                .font(.system(size: 32, weight: .semibold, design: .rounded))
                .foregroundStyle(.white)
            
            Text("AI Music Power")
                .font(.system(size: 32, weight: .bold, design: .rounded))
                .foregroundStyle(.white)
                .shadow(color: .mint.opacity(0.7), radius: 12)
                .shadow(color: .mint.opacity(0.5), radius: 24)
                .shadow(color: .mint.opacity(0.3), radius: 48)
            
            Spacer(minLength: 12)
            
            Text("Unlimited generations, full-quality tracks,")
                .font(.system(size: 16, weight: .regular, design: .rounded))
                .foregroundStyle(.white.opacity(0.64))
                .multilineTextAlignment(.center)
            Text("editing tools and more.")
                .font(.system(size: 16, weight: .regular, design: .rounded))
                .foregroundStyle(.white.opacity(0.64))
                .multilineTextAlignment(.center)
        }
    }
    
    private var PlanView: some View {
        VStack(spacing: 12) {
            
            ZStack(alignment: .topLeading) {
                PlanCard(
                    title: "Weekly Plan",
                    subtitle1: "3 Days Free Trial",
                    subtitle2: "Then $4.99 / week",
                    isSelected: selectedPlan == 0
                )
                .onTapGesture { selectedPlan = 0 }
                
                Image("most_popular")
                    .resizable()
                    .scaledToFit()
                    .frame(height: 34)
                    .offset(x: 10, y: -35)
            }
            
            PlanCard(
                title: "Monthly Plan",
                subtitle1: "Cancel anytime",
                subtitle2: "$12.99 / month",
                isSelected: selectedPlan == 1
            )
            .onTapGesture { selectedPlan = 1 }
            
            PlanCard(
                title: "Yearly Plan",
                subtitle1: "Save up to 75%",
                subtitle2: "$49.99 / year",
                isSelected: selectedPlan == 2
            )
            .onTapGesture { selectedPlan = 2 }
        }
        .padding(.top, 48)
    }
    
    private var BottomView: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("What's included")
                .font(.system(size: 18, weight: .regular, design: .rounded))
                .foregroundStyle(.white.opacity(0.5))
            
            VStack {
                IncludedText(image: "verify", text: "Unlimited Text-to-Music")
                IncludedText(image: "verify", text: "Edit & Mix Your Music")
                IncludedText(image: "verify", text: "Save & Export Without Limits")
                IncludedText(image: "verify", text: "High-Quality Tracks")
                IncludedText(image: "verify", text: "Faster Generation")
            }
            
            Button(action: {}) {
                Text("Get Full Access")
                    .font(.system(size: 18, weight: .semibold, design: .rounded))
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .frame(height: 56)
                    .background(
                        LinearGradient(
                            stops: [
                                .init(color: Color(red: 162/255, green: 0, blue: 1), location: 0.0),
                                .init(color: Color(red: 0, green: 246/255, blue: 1), location: 1.0)
                            ],
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                    )
                    .clipShape(Capsule())
            }
            .padding(.top, 10)
            
            HStack(spacing: 0) {
                Button {}
                label: {
                    Text("Terms of Use")
                        .font(.system(size: 12, weight: .regular, design: .rounded))
                        .foregroundStyle(.white.opacity(0.64))
                }
                .buttonStyle(.plain)
                
                Spacer()
                
                Button {}
                label: {
                    Text("Restore")
                        .font(.system(size: 12, weight: .regular, design: .rounded))
                        .foregroundStyle(.white.opacity(0.64))
                }
                .buttonStyle(.plain)
                
                Spacer()
                
                Button {}
                label: {
                    Text("Privacy Policy")
                        .font(.system(size: 12, weight: .regular, design: .rounded))
                        .foregroundStyle(.white.opacity(0.64))
                }
                .buttonStyle(.plain)
            }
            .padding(.horizontal, 40)
        }
        .padding(10)
    }
    
}

fileprivate struct PlanCard: View {
    
    let title: String
    let subtitle1: String
    let subtitle2: String
    let isSelected: Bool
    
    var body: some View {
        HStack(alignment: .center, spacing: 12) {
            Text(title)
                .font(.system(size: 20, weight: .medium))
                .foregroundStyle(.white)
                .lineLimit(1)
            
            Spacer()
            
            VStack(alignment: .center, spacing: 6) {
                Text(subtitle1)
                    .font(.system(size: 13, weight: .medium))
                    .foregroundStyle(.white.opacity(0.5))
                    .lineLimit(1)
                
                Text(subtitle2)
                    .font(.system(size: 16, weight: .medium))
                    .foregroundStyle(.mint)
                    .lineLimit(1)
            }
            
            Spacer()
            
            Image(isSelected ? "tick-square" : "tick-square-empty")
        }
        .padding(20)
        .background(Color.white.opacity(isSelected ? 0.1 : 0.05))
        .clipShape(RoundedRectangle(cornerRadius: 16))
        .overlay(
            RoundedRectangle(cornerRadius: 16)
                .stroke(
                    isSelected ?
                    LinearGradient(
                        stops: [
                            .init(color: Color(red: 162/255, green: 0, blue: 1), location: 0.0),
                            .init(color: Color(red: 0, green: 246/255, blue: 1), location: 1.0)
                        ],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    ) :
                        LinearGradient(
                            colors: [Color.white.opacity(0.1)],
                            startPoint: .top,
                            endPoint: .bottom
                        ),
                    lineWidth: 2
                )
        )
        .padding(.horizontal, 10)
    }
    
}

fileprivate struct IncludedText: View {
    
    let image: String
    let text: String
    
    var body: some View {
        HStack(spacing: 8) {
            Image(image)
            
            Text(text)
                .font(.system(size: 16, weight: .regular, design: .rounded))
                .foregroundStyle(.white)
            
            Spacer()
        }
    }
    
}

#Preview {
    PayWall()
}
