import SwiftUI

struct PermissionView: View {
    @Environment(PhotoStore.self) private var store

    var body: some View {
        VStack(spacing: 20) {
            Spacer()
            Image(systemName: "photo.stack.fill")
                .font(.system(size: 72))
                .foregroundStyle(.tint)
            Text("Clasifica tus fotos deslizando")
                .font(.title.bold())
                .multilineTextAlignment(.center)
            Text("PhotoSwipe te muestra las fotos nuevas una por una. Marca los álbumes que quieras y desliza a la derecha para guardarlas ahí.")
                .multilineTextAlignment(.center)
                .foregroundStyle(.secondary)
            Text("Necesita acceso completo a tus fotos. Nada sale de tu iPhone.")
                .font(.footnote)
                .multilineTextAlignment(.center)
                .foregroundStyle(.secondary)
            Spacer()
            Button {
                Task { await store.requestPermission() }
            } label: {
                Text("Permitir acceso a Fotos")
                    .fontWeight(.semibold)
                    .frame(maxWidth: .infinity)
            }
            .buttonStyle(.glassProminent)
            .controlSize(.extraLarge)
        }
        .padding(24)
    }
}

struct AccessProblemView: View {
    let limited: Bool
    @Environment(\.openURL) private var openURL

    var body: some View {
        ContentUnavailableView {
            Label(limited ? "Acceso limitado" : "Sin acceso a Fotos", systemImage: "lock.fill")
        } description: {
            Text(limited
                 ? "Diste acceso solo a algunas fotos. Para ver las fotos nuevas y usar tus álbumes, PhotoSwipe necesita acceso completo.\n\nVe a Ajustes → PhotoSwipe → Fotos → Acceso completo."
                 : "Ve a Ajustes → PhotoSwipe → Fotos y elige Acceso completo.")
        } actions: {
            Button("Abrir Ajustes") {
                if let url = URL(string: UIApplication.openSettingsURLString) { openURL(url) }
            }
            .buttonStyle(.glassProminent)
        }
    }
}
