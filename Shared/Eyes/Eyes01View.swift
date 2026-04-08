import SwiftUI

// Eyes Variant 01: Round eyes with pupils and eyelashes
// viewBox: 712 x 354

struct Eyes01View: View {
    var body: some View {
        GeometryReader { geo in
            let w = geo.size.width
            let h = geo.size.height
            ZStack {
                // Left eye outline (black ring)
                Circle()
                    .fill(.black)
                    .frame(width: w * 0.421, height: w * 0.421)
                    .position(x: w * 0.2542, y: h * 0.4718)
                
                // Left eye white
                Circle()
                    .fill(.white)
                    .frame(width: w * 0.3792, height: w * 0.3792)
                    .position(x: w * 0.2542, y: h * 0.4718)
                
                // Left pupil
                Circle()
                    .fill(.black)
                    .frame(width: w * 0.0758, height: w * 0.0758)
                    .position(x: w * 0.3497, y: h * 0.4577)
                
                // Left eyelash
                EyelashShape(isLeft: true)
                    .stroke(.black, style: StrokeStyle(lineWidth: w * 0.0197, lineCap: .round))
                    .frame(width: w * 0.2416, height: h * 0.0847)
                    .position(x: w * 0.2542, y: h * 0.0565)
                
                // Right eye outline (black ring)
                Circle()
                    .fill(.black)
                    .frame(width: w * 0.421, height: w * 0.421)
                    .position(x: w * 0.7430, y: h * 0.4718)
                
                // Right eye white
                Circle()
                    .fill(.white)
                    .frame(width: w * 0.3792, height: w * 0.3792)
                    .position(x: w * 0.7430, y: h * 0.4718)
                
                // Right pupil
                Circle()
                    .fill(.black)
                    .frame(width: w * 0.0758, height: w * 0.0758)
                    .position(x: w * 0.6461, y: h * 0.4577)
                
                // Right eyelash
                EyelashShape(isLeft: false)
                    .stroke(.black, style: StrokeStyle(lineWidth: w * 0.0197, lineCap: .round))
                    .frame(width: w * 0.2416, height: h * 0.0847)
                    .position(x: w * 0.7430, y: h * 0.0565)
            }
        }
        .aspectRatio(712.0 / 354.0, contentMode: .fit)
    }
}

struct EyelashShape: Shape {
    let isLeft: Bool
    
    func path(in rect: CGRect) -> Path {
        var p = Path()
        let w = rect.width, h = rect.height
        // Curved eyelash (eyebrow-like arc)
        p.move(to: .init(x: 0, y: h))
        p.addQuadCurve(
            to: .init(x: w, y: h),
            control: .init(x: w * 0.5, y: 0)
        )
        return p
    }
}
