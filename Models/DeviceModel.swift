import Foundation

struct DeviceModel {
    var modelName: String
    var iosVersion: String
    var chipType: String
    
    // Получаем реальные данные устройства
    static func getCurrent() -> DeviceModel {
        let device = UIDevice.current
        let version = device.systemVersion
        let modelIdentifier = getModelIdentifier()
        let modelName = mapModelToName(identifier: modelIdentifier)
        
        return DeviceModel(
            modelName: modelName,
            iosVersion: "iOS \(version)",
            chipType: getChipType(for: modelIdentifier)
        )
    }
    
    // Получаем идентификатор железа (например, iPhone14,5)
    private static func getModelIdentifier() -> String {
        var systemInfo = utsname()
        uname(&systemInfo)
        let machineMirror = Mirror(reflecting: systemInfo.machine)
        let identifier = machineMirror.children.reduce("") { identifier, element in
            guard let value = element.value as? Int8, value != 0 else { return identifier }
            return identifier + String(UnicodeScalar(UInt8(value)))
        }
        return identifier
    }
    
    // Мапим идентификатор на человеческое имя
    private static func mapModelToName(identifier: String) -> String {
        let mapping: [String: String] = [
            "iPhone14,5": "iPhone 13",
            "iPhone14,4": "iPhone 13 mini",
            "iPhone14,2": "iPhone 13 Pro",
            "iPhone14,3": "iPhone 13 Pro Max",
            "iPhone15,2": "iPhone 14 Pro",
            "iPhone15,3": "iPhone 14 Pro Max",
            "iPhone15,4": "iPhone 15",
            "iPhone15,5": "iPhone 15 Plus",
            "iPhone16,1": "iPhone 15 Pro",
            "iPhone16,2": "iPhone 15 Pro Max",
            "iPhone17,1": "iPhone 16 Pro",
            "iPhone17,2": "iPhone 16 Pro Max",
            "iPhone17,3": "iPhone 16",
            "iPhone17,4": "iPhone 16 Plus"
        ]
        
        // Если модели нет в словаре (например, симулятор), возвращаем идентификатор
        return mapping[identifier] ?? identifier
    }
    
    // Определяем чип (упрощенно, по модели)
    private static func getChipType(for identifier: String) -> String {
        if identifier.hasPrefix("iPhone14,") { return "A15 Bionic" }
        if identifier.hasPrefix("iPhone15,") { return "A16 Bionic" }
        if identifier.hasPrefix("iPhone16,") { return "A17 Pro" }
        if identifier.hasPrefix("iPhone17,") { return "A18 Pro" }
        return "Unknown"
    }
}
