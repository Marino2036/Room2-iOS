import Foundation
struct Usuario: Identifiable, Codable {
    var id = UUID()
    var nombre: String
    var edad: Int
}
