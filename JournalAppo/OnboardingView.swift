//
//  OnboardingView.swift
//  JournalAppo
//

import SwiftUI

extension Color {
    /// YouTube red (#FF0000), used for the onboarding mascot.
    static let youtubeRed = Color(red: 1.0, green: 0.0, blue: 0.0)
    /// Marker-ink color for the mascot's hand-drawn outline and features.
    static let mascotInk = Color(red: 0.20, green: 0.02, blue: 0.02)
}

/// First screen a new user sees: a friendly blob mascot and a welcome message.
struct OnboardingView: View {
    let onGetStarted: () -> Void

    var body: some View {
        VStack(spacing: 24) {
            Spacer()

            BlobMascot()
                .frame(width: 240, height: 240)
                .accessibilityHidden(true)

            VStack(spacing: 8) {
                Text("Hi, I'm Jotty!")
                    .font(.largeTitle.bold())
                Text("Your cozy place to capture moods, moments and memories.")
                    .font(.body)
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.center)
            }
            .padding(.horizontal, 32)

            Spacer()

            Button(action: onGetStarted) {
                Text("Get Started")
                    .font(.headline)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 6)
            }
            .buttonStyle(.borderedProminent)
            .tint(.youtubeRed)
            .padding(.horizontal, 32)
            .padding(.bottom, 24)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.appBackground.ignoresSafeArea())
    }
}

/// A flat, hand-drawn red blob: marker outline, slightly misregistered fill,
/// and wobbly sketched features. No gradients or highlights.
struct BlobMascot: View {
    private let lineStyle = StrokeStyle(lineWidth: 5, lineCap: .round, lineJoin: .round)

    var body: some View {
        ZStack {
            // Sketchy ground line
            SketchLine()
                .stroke(Color.mascotInk.opacity(0.35), style: StrokeStyle(lineWidth: 3, lineCap: .round))
                .frame(width: 130, height: 8)
                .offset(y: 100)

            // Little droplet buddy
            Circle()
                .fill(Color.youtubeRed)
                .overlay(Circle().stroke(Color.mascotInk, style: lineStyle))
                .frame(width: 24, height: 24)
                .offset(x: 106, y: 82)

            // Fill sits a touch off the outline, like a marker drawing
            BlobShape()
                .fill(Color.youtubeRed)
                .frame(width: 190, height: 180)
                .offset(x: 3, y: 3)
            BlobShape()
                .stroke(Color.mascotInk, style: lineStyle)
                .frame(width: 190, height: 180)

            face
                .offset(y: 8)
        }
    }

    private var face: some View {
        ZStack {
            // Eyes: simple inked ovals, one a little taller than the other
            Ellipse().fill(Color.mascotInk)
                .frame(width: 14, height: 24)
                .offset(x: -30, y: -8)
            Ellipse().fill(Color.mascotInk)
                .frame(width: 14, height: 21)
                .offset(x: 30, y: -6)

            // Scribbled cheeks
            ForEach([-54.0, 54.0], id: \.self) { x in
                CheekScribble()
                    .stroke(Color.mascotInk.opacity(0.45), style: StrokeStyle(lineWidth: 3, lineCap: .round))
                    .frame(width: 20, height: 10)
                    .offset(x: x, y: 20)
            }

            // Single-stroke smile
            Smile()
                .stroke(Color.mascotInk, style: StrokeStyle(lineWidth: 5, lineCap: .round))
                .frame(width: 34, height: 14)
                .offset(x: 1, y: 20)
        }
    }
}

/// Organic, slightly lopsided blob outline.
private struct BlobShape: Shape {
    func path(in rect: CGRect) -> Path {
        func p(_ x: CGFloat, _ y: CGFloat) -> CGPoint {
            CGPoint(x: rect.minX + rect.width * x, y: rect.minY + rect.height * y)
        }

        var path = Path()
        path.move(to: p(0.46, 0.02))
        path.addCurve(to: p(0.93, 0.46), control1: p(0.72, 0.00), control2: p(0.90, 0.22))
        path.addCurve(to: p(0.96, 0.84), control1: p(0.96, 0.60), control2: p(1.00, 0.72))
        path.addCurve(to: p(0.50, 0.99), control1: p(0.92, 0.97), control2: p(0.72, 1.00))
        path.addCurve(to: p(0.04, 0.84), control1: p(0.28, 1.00), control2: p(0.08, 0.97))
        path.addCurve(to: p(0.07, 0.46), control1: p(0.00, 0.72), control2: p(0.04, 0.60))
        path.addCurve(to: p(0.46, 0.02), control1: p(0.10, 0.22), control2: p(0.24, 0.04))
        path.closeSubpath()
        return path
    }
}

/// Simple curved smile drawn in one stroke.
private struct Smile: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        path.move(to: CGPoint(x: rect.minX, y: rect.minY))
        path.addQuadCurve(
            to: CGPoint(x: rect.maxX, y: rect.minY + 2),
            control: CGPoint(x: rect.midX, y: rect.maxY * 2)
        )
        return path
    }
}

/// Two quick diagonal marks, like a pen-scribbled blush.
private struct CheekScribble: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        path.move(to: CGPoint(x: rect.minX, y: rect.maxY))
        path.addLine(to: CGPoint(x: rect.midX - 1, y: rect.minY))
        path.move(to: CGPoint(x: rect.midX + 2, y: rect.maxY))
        path.addLine(to: CGPoint(x: rect.maxX, y: rect.minY))
        return path
    }
}

/// A loose, slightly wavy underline for the ground.
private struct SketchLine: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        path.move(to: CGPoint(x: rect.minX, y: rect.midY))
        path.addCurve(
            to: CGPoint(x: rect.maxX, y: rect.midY - 1),
            control1: CGPoint(x: rect.width * 0.3, y: rect.maxY),
            control2: CGPoint(x: rect.width * 0.7, y: rect.minY)
        )
        return path
    }
}

#Preview {
    OnboardingView(onGetStarted: {})
}
