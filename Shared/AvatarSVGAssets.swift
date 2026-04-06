import Foundation

enum AvatarSVGAssets {
    // Source SVG body_variant_01 (kept as reusable raw asset string for future parser-based renderer).
    static let bodyVariant01 = """
    <svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 1024 1024\">
      <defs><style>:root{--outline-color:#550d29;--body-color:#85d7ab;--body-accent-color:#62c08d;--body-highlight-color:#c8efd6;}</style></defs>
      <path id=\"outline\" fill=\"var(--outline-color)\" d=\"M511.90 185.53 ... Z\"/>
      <path id=\"body-base\" fill=\"var(--body-color)\" d=\"M702.03 522.34 ... Z\"/>
      <path id=\"arm-right-fill\" fill=\"var(--body-color)\" d=\"M710.96 495.71 ... Z\"/>
      <path id=\"arm-left-fill\" fill=\"var(--body-color)\" d=\"M311.95 496.91 ... Z\"/>
      <path id=\"body-highlight\" fill=\"var(--body-highlight-color)\" d=\"M471.44 197.41 ... Z\"/>
      <path id=\"side-accent-left\" fill=\"var(--body-accent-color)\" d=\"M321.95 520.97 ... Z\"/>
      <path id=\"side-accent-right\" fill=\"var(--body-accent-color)\" d=\"M710.96 495.71 ... Z\"/>
      <path id=\"lower-accent\" fill=\"var(--body-accent-color)\" d=\"M690.78 659.81 ... Z\"/>
      <path id=\"foot-highlight-right\" fill=\"var(--body-color)\" d=\"M591.69 830.61 ... Z\"/>
      <path id=\"foot-highlight-left\" fill=\"var(--body-color)\" d=\"M427.31 830.04 ... Z\"/>
    </svg>
    """

    // Source SVG eyes_variant_01 (stored for modular eye system growth).
    static let eyesVariant01 = """
    <svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 712 354\">
      <defs><style>:root{--eye-outline:#000;--eye-white:#fff;--pupil:#000;--brow:#000;}</style></defs>
      <g id=\"left-eye-system\"><circle cx=\"181\" cy=\"167\" r=\"150\" fill=\"var(--eye-outline)\"/><circle cx=\"181\" cy=\"167\" r=\"135\" fill=\"var(--eye-white)\"/><circle cx=\"249\" cy=\"162\" r=\"27\" fill=\"var(--pupil)\"/></g>
      <g id=\"right-eye-system\"><circle cx=\"529\" cy=\"167\" r=\"150\" fill=\"var(--eye-outline)\"/><circle cx=\"529\" cy=\"167\" r=\"135\" fill=\"var(--eye-white)\"/><circle cx=\"460\" cy=\"162\" r=\"27\" fill=\"var(--pupil)\"/></g>
    </svg>
    """
}
