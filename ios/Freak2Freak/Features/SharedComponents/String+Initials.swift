import Foundation

extension String {
    var initials: String {
        let parts = self.split(separator: " ")
        let letters = parts.compactMap { $0.first }
        
        return String(letters.prefix(2)).uppercased()
    }
}
