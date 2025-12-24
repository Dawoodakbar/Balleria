import Foundation

enum DeviceStatus: String, Codable, CaseIterable {
    case healthy = "Healthy"
    case serviceDue = "Service Due"
    case offline = "Offline/Theft"
}

enum DeviceType: String, Codable {
    case airSeat = "AirSeat"
    case airCube = "AirCube"
}

struct Device: Identifiable, Codable {
    var id: String
    var name: String
    var type: DeviceType
    var room: String
    var floor: String
    var lastMaintenance: Date
    var status: DeviceStatus
    var usageToday: String
    var connectivity: String
    var locationCoords: String? // For the map
}

enum MaintenanceType: String, Codable, CaseIterable {
    case cleaning = "Cleaning"
    case battery = "Battery"
    case cartridge = "Cartridge"
    case completed = "Completed"
}

struct MaintenanceTask: Identifiable, Codable {
    var id = UUID()
    var type: MaintenanceType
    var deviceName: String
    var deviceId: String
    var room: String
    var floor: String
    var lastDone: Date
    var frequency: String
    var levelPercentage: Int? // For battery/fragrance
    var iconName: String?
}

struct MaintenanceRecord: Identifiable, Codable {
    var id = UUID()
    var deviceName: String
    var deviceType: DeviceType
    var room: String
    var floor: String
    var taskPerformed: String
    var date: Date
    var performedBy: String
}

enum IncidentType: String, Codable, CaseIterable {
    case deviceMoved = "Device Moved"
    case unexpectedLocation = "Unexpected Location"
    case deviceMissing = "Device Missing"
    case other = "Other"
}

struct LocationHistory: Identifiable {
    var id = UUID()
    var time: String
    var location: String
}

struct FAQItem: Identifiable {
    var id = UUID()
    var question: String
    var answer: String
}

struct UserProfile: Codable {
    var name: String
    var email: String
    var profileImage: String? // Name or URL
}
