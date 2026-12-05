import SwiftUI
import UniformTypeIdentifiers
import Combine

struct WallpaperView: View {
    @ObservedObject var wallpaperManager: WallpaperManager
    @State private var isImporting = false
    @State private var showingDeleteAlert = false
    @State private var errorMessage: String?
    
    private var tendiesType: UTType {
        UTType(filenameExtension: "tendies") ?? .data
    }
    
    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()
            
            VStack(alignment: .leading, spacing: 24) {
                Text("Управление обоями")
                    .font(.system(size: 20, weight: .bold))
                    .foregroundColor(.white)
                    .padding(.horizontal)
                    .padding(.top)
                
                VStack(spacing: 0) {
                    Button(action: { isImporting = true }) {
                        HStack {
                            Image(systemName: "square.and.arrow.down")
                                .foregroundColor(.white)
                                .frame(width: 32, height: 32)
                                .background(Color.blue)
                                .cornerRadius(8)
                            Text("Импорт .tendies")
                                .foregroundColor(.white)
                            Spacer()
                        }
                        .padding()
                    }
                    
                    Divider().background(Color.gray.opacity(0.3))
                    
                    Button(action: { wallpaperManager.resetCollections() }) {
                        HStack {
                            Image(systemName: "arrow.counterclockwise.circle.fill")
                                .foregroundColor(.white)
                                .frame(width: 32, height: 32)
                                .background(Color.orange)
                                .cornerRadius(8)
                            Text("Сбросить коллекции")
                                .foregroundColor(.orange)
                            Spacer()
                        }
                        .padding()
                    }
                    
                    Divider().background(Color.gray.opacity(0.3))
                    
                    Button(action: { showingDeleteAlert = true }) {
                        HStack {
                            Image(systemName: "trash.fill")
                                .foregroundColor(.white)
                                .frame(width: 32, height: 32)
                                .background(Color.red)
                                .cornerRadius(8)
                            Text("Удалить все обои")
                                .foregroundColor(.red)
                            Spacer()
                        }
                        .padding()
                    }
                }
                .background(Color(.systemGray6))
                .cornerRadius(20)
                .padding(.horizontal)
                
                if wallpaperManager.importedWallpapers.isEmpty {
                    Text("Нет загруженных обоев")
                        .foregroundColor(.gray)
                        .padding(.horizontal)
                } else {
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 12) {
                            ForEach(wallpaperManager.importedWallpapers, id: \.self) { wallpaper in
                                RoundedRectangle(cornerRadius: 12)
                                    .fill(Color.gray.opacity(0.3))
                                    .frame(width: 100, height: 180)
                                    .overlay(
                                        Text(wallpaper)
                                            .font(.caption2)
                                            .foregroundColor(.white)
                                            .padding(4)
                                    )
                            }
                        }
                        .padding(.horizontal)
                    }
                }
                
                Spacer()
            }
            .fileImporter(
                isPresented: $isImporting,
                allowedContentTypes: [tendiesType],
                allowsMultipleSelection: false
            ) { result in
                switch result {
                case .success(let urls):
                    if let url = urls.first {
                        guard url.startAccessingSecurityScopedResource() else {
                            errorMessage = "Нет доступа к файлу"
                            return
                        }
                        defer { url.stopAccessingSecurityScopedResource() }
                        
                        wallpaperManager.importTendies(url: url)
                    }
                case .failure(let error):
                    errorMessage = error.localizedDescription
                }
            }
            .alert(isPresented: $showingDeleteAlert) {
                Alert(
                    title: Text("Удалить все обои?"),
                    message: Text("Это действие нельзя отменить."),
                    primaryButton: .destructive(Text("Удалить")) {
                        wallpaperManager.deleteAllWallpapers()
                    },
                    secondaryButton: .cancel(Text("Отмена"))
                )
            }
            .alert(item: $errorMessage) { msg in
                Alert(title: Text("Ошибка"), message: Text(msg), dismissButton: .default(Text("Ок")))
            }
        }
        .navigationTitle("Обои и постеры")
        .navigationBarTitleDisplayMode(.inline)
    }
}

extension String: Identifiable {
    public var id: String { self }
}
