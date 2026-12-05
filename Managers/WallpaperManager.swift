import SwiftUI
import Combine

class WallpaperManager: ObservableObject {
    @Published var importedWallpapers: [String] = []
    
    func importTendies(url: URL) {
        guard url.pathExtension.lowercased() == "tendies" else {
            print("Неверный формат файла: \(url.lastPathComponent)")
            return
        }
        
        DispatchQueue.main.async {
            self.importedWallpapers.append(url.lastPathComponent)
        }
    }
    
    func resetCollections() {
        importedWallpapers.removeAll()
    }
    
    func deleteAllWallpapers() {
        importedWallpapers.removeAll()
    }
}
