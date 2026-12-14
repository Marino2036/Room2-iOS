import SwiftUI
struct ContentView: View {
    @StateObject private var gestor = GestorUsuarios()
    @State private var nombre = ""
    @State private var edad = ""
    @State private var busqueda = ""
    var filtrados: [Usuario] { gestor.usuarios.filter { busqueda.isEmpty || $0.nombre.localizedCaseInsensitiveContains(busqueda) } }
    var body: some View {
        NavigationStack {
            List {
                Section("Registrar usuario") {
                    TextField("Nombre", text: $nombre)
                    TextField("Edad", text: $edad).keyboardType(.numberPad)
                    Button("Registrar") {
                        guard let numero = Int(edad), (0...120).contains(numero), !nombre.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else { return }
                        gestor.usuarios.append(Usuario(nombre: nombre.trimmingCharacters(in: .whitespacesAndNewlines), edad: numero))
                        nombre = ""; edad = ""
                    }.disabled(nombre.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty || !(0...120).contains(Int(edad) ?? -1))
                }
                Section("Directorio (\(filtrados.count))") {
                    TextField("Buscar usuario", text: $busqueda)
                    ForEach(filtrados) { usuario in
                        HStack { Image(systemName: "person.crop.circle.fill").foregroundStyle(.blue); VStack(alignment: .leading) { Text(usuario.nombre).font(.headline); Text("\(usuario.edad) años").foregroundStyle(.secondary) } }
                    }.onDelete { indices in
                        let ids = indices.map { filtrados[$0].id }
                        gestor.usuarios.removeAll { ids.contains($0.id) }
                    }
                }
            }.navigationTitle("Room2").toolbar { EditButton() }
        }
    }
}
