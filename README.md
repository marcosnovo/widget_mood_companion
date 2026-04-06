# AvatarWidget iOS Starter (SwiftUI + WidgetKit + HealthKit)

Base MVP nativa para iOS centrada en un widget con avatar 2D que refleja estado diario a partir de HealthKit.

## Abrir en Xcode
1. En tu Mac instala XcodeGen (`brew install xcodegen`).
2. Desde la raíz del repo ejecuta: `xcodegen generate`.
3. Abre `AvatarWidget.xcodeproj` en Xcode.
4. Selecciona tu Team en **Signing & Capabilities** para app y widget.
5. Verifica **App Groups** (`group.com.example.AvatarWidget`) en ambos targets.
6. Verifica **HealthKit** en el target de la app.
7. Ejecuta en dispositivo/simulador iOS 17+.

## Arquitectura rápida
- App calcula snapshot y lo guarda en App Group.
- Widget solo lee snapshot y renderiza (sin lógica pesada).
- Reglas de estado en `AvatarStateEngine` con histéresis simple.

## Carpetas
- `App/`, `Features/`, `Domain/`, `Services/`, `Shared/`, `Widget/`, `Config/`.
