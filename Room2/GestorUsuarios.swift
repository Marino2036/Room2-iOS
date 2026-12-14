import SwiftUI
final class GestorUsuarios: ObservableObject {
    @Published var usuarios: [Usuario] = [] {
        didSet { if let datos = try? JSONEncoder().encode(usuarios) { UserDefaults.standard.set(datos, forKey: "usuarios") } }
    }
    init() {
        if let datos = UserDefaults.standard.data(forKey: "usuarios"), let registros = try? JSONDecoder().decode([Usuario].self, from: datos) { usuarios = registros }
    }
}
