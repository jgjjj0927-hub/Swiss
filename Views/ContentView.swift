import SwiftUI

struct ContentView: View {
    @StateObject private var exploitManager = ExploitManager()
    @StateObject private var wallpaperManager = WallpaperManager()
    
    var body: some View {
        NavigationView {
            ZStack {
                Color.black.ignoresSafeArea()
                
                ScrollView {
                    VStack(spacing: 24) {
                        HeaderView()
                        
                        DeviceCardView(device: DeviceModel.getCurrent())
                        
                        VStack(alignment: .leading, spacing: 12) {
                            Text("Движок эксплойта")
                                .font(.system(size: 14, weight: .semibold))
                                .foregroundColor(.gray)
                                .padding(.horizontal)
                            
                            Picker("Exploit", selection: $exploitManager.selectedExploit) {
                                ForEach(ExploitType.allCases, id: \.self) { type in
                                    Text(type.rawValue).tag(type)
                                }
                            }
                            .pickerStyle(SegmentedPickerStyle())
                            .padding(.horizontal)
                        }
                        
                        NavigationLink(destination: WallpaperView(wallpaperManager: wallpaperManager)) {
                            HStack {
                                Image(systemName: "photo.stack")
                                    .foregroundColor(.purple)
                                Text("Анимированные обои")
                                    .foregroundColor(.white)
                                Spacer()
                                Image(systemName: "chevron.right")
                                    .foregroundColor(.gray)
                            }
                            .padding()
                            .background(Color(.systemGray6))
                            .cornerRadius(16)
                            .padding(.horizontal)
                        }
                        
                        VStack(alignment: .leading, spacing: 12) {
                            Text("Действия")
                                .font(.system(size: 14, weight: .semibold))
                                .foregroundColor(.gray)
                                .padding(.horizontal)
                            
                            Button(action: {
                                exploitManager.triggerExploit { success in
                                    if success {
                                        exploitManager.respring()
                                    }
                                }
                            }) {
                                HStack {
                                    Image(systemName: "arrow.clockwise")
                                        .foregroundColor(.blue)
                                    Text("Быстрый перезапуск (Respring)")
                                        .foregroundColor(.blue)
                                    Spacer()
                                    if exploitManager.isExploiting {
                                        ProgressView()
                                            .progressViewStyle(CircularProgressViewStyle(tint: .blue))
                                    }
                                }
                                .padding()
                                .background(Color(.systemGray6))
                                .cornerRadius(16)
                                .padding(.horizontal)
                            }
                            .disabled(exploitManager.isExploiting)
                        }
                        
                        Spacer()
                    }
                    .padding(.vertical)
                }
            }
            .navigationBarHidden(true)
        }
    }
}

struct HeaderView: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Swiss Knife")
                .font(.system(size: 42, weight: .bold))
                .foregroundColor(.white)
            
            HStack {
                Image(systemName: "paperplane.fill")
                Text("by Werpon tg @iosfreedom")
            }
            .font(.system(size: 14, weight: .medium))
            .foregroundColor(.white)
            .padding(.horizontal, 16)
            .padding(.vertical, 10)
            .background(Color.blue)
            .cornerRadius(20)
        }
        .padding(.horizontal)
        .padding(.top, 40)
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}
