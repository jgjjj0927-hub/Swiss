import SwiftUI

struct DeviceCardView: View {
    let device: DeviceModel
    
    var body: some View {
        VStack(spacing: 0) {
            HStack(spacing: 16) {
                Image(systemName: "iphone")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 60, height: 100)
                    .foregroundColor(.white)
                    .padding(.horizontal, 10)
                
                VStack(alignment: .leading, spacing: 4) {
                    Text(device.modelName)
                        .font(.system(size: 18, weight: .bold))
                        .foregroundColor(.white)
                    
                    Text(device.iosVersion)
                        .font(.system(size: 14))
                        .foregroundColor(.gray)
                    
                    Text("\(device.chipType)\nWorseQuery")
                        .font(.system(size: 12, weight: .medium))
                        .foregroundColor(.cyan)
                        .padding(.horizontal, 10)
                        .padding(.vertical, 6)
                        .background(Color.cyan.opacity(0.15))
                        .cornerRadius(12)
                }
                Spacer()
            }
            .padding()
            
            Divider().background(Color.gray.opacity(0.3))
            
            Button(action: {}) {
                HStack {
                    Text("Сменить цвет и модель")
                        .foregroundColor(.white)
                    Spacer()
                    Image(systemName: "chevron.right").foregroundColor(.gray)
                }
                .padding()
            }
            
            Divider().background(Color.gray.opacity(0.3))
            
            Button(action: {}) {
                HStack {
                    Text("Сменить язык")
                        .foregroundColor(.white)
                    Spacer()
                    Image(systemName: "chevron.right").foregroundColor(.gray)
                }
                .padding()
            }
        }
        .background(Color(.systemGray6))
        .cornerRadius(20)
        .padding(.horizontal)
    }
}
