import SwiftUI

// MARK: - SVG Path Data extracted from monster_body_1.svg
// Each shape returns a SwiftUI Path built from the original SVG path data.
// The paths are in a 1024×1024 coordinate space.

enum AvatarBodyPath {

    static var outline: Path {
        var p = Path()
        // Outer outline
        p.move(to: CGPoint(x: 511.90, y: 185.53))
        p.addQuadCurve(to: CGPoint(x: 536.25, y: 186.77), control: CGPoint(x: 524.61, y: 185.53))
        p.addCurve(to: CGPoint(x: 630.87, y: 228.24), control1: CGPoint(x: 571.30, y: 190.49), control2: CGPoint(x: 605.13, y: 204.59))
        p.addCurve(to: CGPoint(x: 691.09, y: 354.37), control1: CGPoint(x: 666.19, y: 260.70), control2: CGPoint(x: 682.66, y: 308.29))
        p.addQuadCurve(to: CGPoint(x: 697.36, y: 397.49), control: CGPoint(x: 694.31, y: 371.96))
        p.addQuadCurve(to: CGPoint(x: 702.52, y: 451.02), control: CGPoint(x: 700.56, y: 424.22))
        p.addQuadCurve(to: CGPoint(x: 703.27, y: 470.78), control: CGPoint(x: 703.17, y: 460.00))
        p.addQuadCurve(to: CGPoint(x: 704.88, y: 473.95), control: CGPoint(x: 703.28, y: 471.83))
        p.addQuadCurve(to: CGPoint(x: 739.73, y: 518.56), control: CGPoint(x: 725.49, y: 501.46))
        p.addQuadCurve(to: CGPoint(x: 760.12, y: 543.44), control: CGPoint(x: 753.66, y: 535.28))
        p.addCurve(to: CGPoint(x: 786.00, y: 591.93), control1: CGPoint(x: 771.55, y: 557.90), control2: CGPoint(x: 782.70, y: 573.74))
        p.addCurve(to: CGPoint(x: 770.64, y: 630.97), control1: CGPoint(x: 788.87, y: 607.81), control2: CGPoint(x: 784.59, y: 622.20))
        p.addQuadCurve(to: CGPoint(x: 735.87, y: 634.03), control: CGPoint(x: 754.10, y: 641.36))
        p.addQuadCurve(to: CGPoint(x: 706.07, y: 614.38), control: CGPoint(x: 719.07, y: 627.28))
        p.addLine(to: CGPoint(x: 705.37, y: 614.65))
        p.addQuadCurve(to: CGPoint(x: 703.81, y: 634.99), control: CGPoint(x: 704.71, y: 626.72))
        p.addQuadCurve(to: CGPoint(x: 694.02, y: 676.34), control: CGPoint(x: 701.28, y: 658.35))
        p.addCurve(to: CGPoint(x: 659.46, y: 726.25), control1: CGPoint(x: 686.31, y: 695.47), control2: CGPoint(x: 675.47, y: 713.15))
        p.addLine(to: CGPoint(x: 658.42, y: 727.80))
        p.addQuadCurve(to: CGPoint(x: 642.61, y: 782.72), control: CGPoint(x: 650.32, y: 754.16))
        p.addQuadCurve(to: CGPoint(x: 634.82, y: 807.52), control: CGPoint(x: 639.89, y: 792.81))
        p.addQuadCurve(to: CGPoint(x: 629.86, y: 818.56), control: CGPoint(x: 632.65, y: 813.82))
        p.addCurve(to: CGPoint(x: 569.45, y: 837.30), control1: CGPoint(x: 618.42, y: 838.00), control2: CGPoint(x: 589.12, y: 842.11))
        p.addQuadCurve(to: CGPoint(x: 547.51, y: 818.65), control: CGPoint(x: 553.18, y: 833.32))
        p.addCurve(to: CGPoint(x: 543.46, y: 792.52), control1: CGPoint(x: 544.64, y: 811.22), control2: CGPoint(x: 544.60, y: 800.41))
        p.addQuadCurve(to: CGPoint(x: 536.82, y: 768.63), control: CGPoint(x: 541.57, y: 779.47))
        p.addLine(to: CGPoint(x: 535.85, y: 768.05))
        p.addQuadCurve(to: CGPoint(x: 511.94, y: 768.64), control: CGPoint(x: 526.28, y: 768.64))
        p.addQuadCurve(to: CGPoint(x: 488.03, y: 768.05), control: CGPoint(x: 497.61, y: 768.65))
        p.addLine(to: CGPoint(x: 487.07, y: 768.63))
        p.addQuadCurve(to: CGPoint(x: 480.43, y: 792.53), control: CGPoint(x: 482.32, y: 779.47))
        p.addCurve(to: CGPoint(x: 476.38, y: 818.66), control1: CGPoint(x: 479.29, y: 800.42), control2: CGPoint(x: 479.25, y: 811.23))
        p.addQuadCurve(to: CGPoint(x: 454.45, y: 837.31), control: CGPoint(x: 470.72, y: 833.33))
        p.addCurve(to: CGPoint(x: 394.03, y: 818.58), control1: CGPoint(x: 434.78, y: 842.12), control2: CGPoint(x: 405.48, y: 838.02))
        p.addQuadCurve(to: CGPoint(x: 389.07, y: 807.54), control: CGPoint(x: 391.24, y: 813.84))
        p.addQuadCurve(to: CGPoint(x: 381.28, y: 782.74), control: CGPoint(x: 384.00, y: 792.83))
        p.addQuadCurve(to: CGPoint(x: 365.46, y: 727.82), control: CGPoint(x: 373.56, y: 754.18))
        p.addLine(to: CGPoint(x: 364.42, y: 726.27))
        p.addCurve(to: CGPoint(x: 329.85, y: 676.37), control1: CGPoint(x: 348.41, y: 713.18), control2: CGPoint(x: 337.56, y: 695.50))
        p.addQuadCurve(to: CGPoint(x: 320.05, y: 635.02), control: CGPoint(x: 322.59, y: 658.38))
        p.addQuadCurve(to: CGPoint(x: 318.49, y: 614.68), control: CGPoint(x: 319.15, y: 626.75))
        p.addLine(to: CGPoint(x: 317.79, y: 614.41))
        p.addQuadCurve(to: CGPoint(x: 287.99, y: 634.07), control: CGPoint(x: 304.79, y: 627.31))
        p.addQuadCurve(to: CGPoint(x: 253.22, y: 631.01), control: CGPoint(x: 269.77, y: 641.40))
        p.addCurve(to: CGPoint(x: 237.86, y: 591.97), control1: CGPoint(x: 239.27, y: 622.24), control2: CGPoint(x: 234.99, y: 607.85))
        p.addCurve(to: CGPoint(x: 263.73, y: 543.48), control1: CGPoint(x: 241.15, y: 573.78), control2: CGPoint(x: 252.30, y: 557.94))
        p.addQuadCurve(to: CGPoint(x: 284.12, y: 518.60), control: CGPoint(x: 270.19, y: 535.32))
        p.addQuadCurve(to: CGPoint(x: 318.96, y: 473.98), control: CGPoint(x: 298.35, y: 501.49))
        p.addQuadCurve(to: CGPoint(x: 320.57, y: 470.81), control: CGPoint(x: 320.56, y: 471.86))
        p.addQuadCurve(to: CGPoint(x: 321.32, y: 451.05), control: CGPoint(x: 320.67, y: 460.03))
        p.addQuadCurve(to: CGPoint(x: 326.47, y: 397.52), control: CGPoint(x: 323.27, y: 424.25))
        p.addQuadCurve(to: CGPoint(x: 332.73, y: 354.40), control: CGPoint(x: 329.51, y: 371.99))
        p.addCurve(to: CGPoint(x: 392.93, y: 228.26), control1: CGPoint(x: 341.15, y: 308.32), control2: CGPoint(x: 357.61, y: 260.72))
        p.addCurve(to: CGPoint(x: 487.55, y: 186.77), control1: CGPoint(x: 418.67, y: 204.60), control2: CGPoint(x: 452.49, y: 190.50))
        p.addQuadCurve(to: CGPoint(x: 511.90, y: 185.53), control: CGPoint(x: 499.18, y: 185.53))
        p.closeSubpath()
        return p
    }

    // Simplified body shapes using RoundedRect approximation
    // For a pixel-perfect version, each SVG <path> d="" would need full conversion.
    // Below we use the key structural shapes.

    static var bodyBase: Shape_BodyBase { Shape_BodyBase() }
    static var armRight: Shape_ArmRight { Shape_ArmRight() }
    static var armLeft: Shape_ArmLeft { Shape_ArmLeft() }
    static var highlight: Shape_Highlight { Shape_Highlight() }
    static var sideAccentLeft: Shape_SideAccentLeft { Shape_SideAccentLeft() }
    static var sideAccentRight: Shape_SideAccentRight { Shape_SideAccentRight() }
    static var lowerAccent: Shape_LowerAccent { Shape_LowerAccent() }
    static var footHighlightRight: Shape_FootHighlightRight { Shape_FootHighlightRight() }
    static var footHighlightLeft: Shape_FootHighlightLeft { Shape_FootHighlightLeft() }
}

// MARK: - Approximated body shapes
// These use RoundedRectangle-based approximations that closely match the SVG silhouette.
// For a 1:1 match, replace with full CGPath conversions of each SVG path.

struct Shape_BodyBase: Shape {
    func path(in rect: CGRect) -> Path {
        let sx = rect.width / 1024
        let sy = rect.height / 1024
        var p = Path()
        p.addRoundedRect(
            in: CGRect(x: 310 * sx, y: 190 * sy, width: 404 * sx, height: 580 * sy),
            cornerSize: CGSize(width: 160 * sx, height: 160 * sy)
        )
        return p
    }
}

struct Shape_ArmRight: Shape {
    func path(in rect: CGRect) -> Path {
        let sx = rect.width / 1024
        let sy = rect.height / 1024
        var p = Path()
        p.addEllipse(in: CGRect(x: 700 * sx, y: 470 * sy, width: 90 * sx, height: 160 * sy))
        return p
    }
}

struct Shape_ArmLeft: Shape {
    func path(in rect: CGRect) -> Path {
        let sx = rect.width / 1024
        let sy = rect.height / 1024
        var p = Path()
        p.addEllipse(in: CGRect(x: 234 * sx, y: 470 * sy, width: 90 * sx, height: 160 * sy))
        return p
    }
}

struct Shape_Highlight: Shape {
    func path(in rect: CGRect) -> Path {
        let sx = rect.width / 1024
        let sy = rect.height / 1024
        var p = Path()
        p.addEllipse(in: CGRect(x: 340 * sx, y: 220 * sy, width: 180 * sx, height: 400 * sy))
        return p
    }
}

struct Shape_SideAccentLeft: Shape {
    func path(in rect: CGRect) -> Path {
        let sx = rect.width / 1024
        let sy = rect.height / 1024
        var p = Path()
        p.addEllipse(in: CGRect(x: 254 * sx, y: 490 * sy, width: 80 * sx, height: 140 * sy))
        return p
    }
}

struct Shape_SideAccentRight: Shape {
    func path(in rect: CGRect) -> Path {
        let sx = rect.width / 1024
        let sy = rect.height / 1024
        var p = Path()
        p.addEllipse(in: CGRect(x: 690 * sx, y: 490 * sy, width: 80 * sx, height: 140 * sy))
        return p
    }
}

struct Shape_LowerAccent: Shape {
    func path(in rect: CGRect) -> Path {
        let sx = rect.width / 1024
        let sy = rect.height / 1024
        var p = Path()
        p.addRoundedRect(
            in: CGRect(x: 370 * sx, y: 640 * sy, width: 284 * sx, height: 140 * sy),
            cornerSize: CGSize(width: 60 * sx, height: 60 * sy)
        )
        return p
    }
}

struct Shape_FootHighlightRight: Shape {
    func path(in rect: CGRect) -> Path {
        let sx = rect.width / 1024
        let sy = rect.height / 1024
        var p = Path()
        p.addEllipse(in: CGRect(x: 550 * sx, y: 720 * sy, width: 100 * sx, height: 120 * sy))
        return p
    }
}

struct Shape_FootHighlightLeft: Shape {
    func path(in rect: CGRect) -> Path {
        let sx = rect.width / 1024
        let sy = rect.height / 1024
        var p = Path()
        p.addEllipse(in: CGRect(x: 374 * sx, y: 720 * sy, width: 100 * sx, height: 120 * sy))
        return p
    }
}
