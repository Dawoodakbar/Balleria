import Foundation

struct MockData {
    // MARK: - Device Statistics
    static let totalDeviceCount: Int = 500
    static let healthyDeviceCount: Int = 300
    static let serviceDueCount: Int = 100
    static let offlineCount: Int = 100
    
    // MARK: - Devices
    static let devices: [Device] = [
        Device(id: "#523456", name: "AirSeat", type: .airSeat, room: "04", floor: "01", lastMaintenance: Date().addingTimeInterval(-86400 * 3), status: .healthy, usageToday: "4 users", connectivity: "WiFi"),
        Device(id: "#623456", name: "AirCube", type: .airCube, room: "103", floor: "01", lastMaintenance: Date().addingTimeInterval(-86400 * 5), status: .serviceDue, usageToday: "12 users", connectivity: "WiFi"),
        Device(id: "#723456", name: "AirSeat", type: .airSeat, room: "12", floor: "02", lastMaintenance: Date().addingTimeInterval(-86400 * 10), status: .offline, usageToday: "0 users", connectivity: "Offline"),
        Device(id: "#823456", name: "AirCube", type: .airCube, room: "02", floor: "01", lastMaintenance: Date().addingTimeInterval(-86400 * 2), status: .healthy, usageToday: "8 users", connectivity: "WiFi"),
        Device(id: "#923456", name: "AirSeat", type: .airSeat, room: "05", floor: "02", lastMaintenance: Date().addingTimeInterval(-86400 * 7), status: .serviceDue, usageToday: "6 users", connectivity: "WiFi")
    ]
    
    // MARK: - Today's Tasks
    static let todaysTasks: [MaintenanceTask] = [
        MaintenanceTask(type: .cleaning, deviceName: "AirSeat", deviceId: "#12098", room: "04", floor: "01", lastDone: Date().addingTimeInterval(-7200), frequency: "Every 2 days", iconName: "toilet"),
        MaintenanceTask(type: .battery, deviceName: "AirCube", deviceId: "#13099", room: "103", floor: "01", lastDone: Date().addingTimeInterval(-86400 * 30), frequency: "Every 6 months", levelPercentage: 15, iconName: "bolt.fill"),
        MaintenanceTask(type: .cartridge, deviceName: "AirCube", deviceId: "#14100", room: "05", floor: "02", lastDone: Date().addingTimeInterval(-86400 * 15), frequency: "Every 200 hrs", levelPercentage: 8, iconName: "air.purifier")
    ]
    
    // MARK: - Maintenance Tasks
    static let maintenanceTasks: [MaintenanceTask] = [
        MaintenanceTask(type: .battery, deviceName: "AirSafe", deviceId: "#12098", room: "102", floor: "01", lastDone: Date().addingTimeInterval(-86400), frequency: "Every 6 months", iconName: "bolt.fill"),
        MaintenanceTask(type: .cartridge, deviceName: "AirCube", deviceId: "#12098", room: "104", floor: "02", lastDone: Date().addingTimeInterval(-86400 * 5), frequency: "Every 200 hrs", iconName: "air.purifier")
    ]
    
    // MARK: - Cleaning Tasks
    static let cleaningTasks: [MaintenanceTask] = [
        MaintenanceTask(type: .cleaning, deviceName: "AirSeat", deviceId: "#12098 AirSeat", room: "04", floor: "01", lastDone: Date().addingTimeInterval(-3600), frequency: "Every 2 days or after 50 uses", iconName: "toilet"),
        MaintenanceTask(type: .cleaning, deviceName: "AirSeat", deviceId: "#12099 AirSeat", room: "05", floor: "01", lastDone: Date().addingTimeInterval(-86400), frequency: "Every 2 days or after 50 uses", iconName: "toilet"),
        MaintenanceTask(type: .cleaning, deviceName: "AirSeat", deviceId: "#12100 AirSeat", room: "06", floor: "01", lastDone: Date().addingTimeInterval(-172800), frequency: "Every 2 days or after 50 uses", iconName: "toilet"),
        MaintenanceTask(type: .cleaning, deviceName: "AirSeat", deviceId: "#12101 AirSeat", room: "07", floor: "01", lastDone: Date().addingTimeInterval(-345600), frequency: "Every 2 days or after 50 uses", iconName: "toilet")
    ]
    
    // MARK: - Battery Tasks
    static let batteryTasks: [MaintenanceTask] = [
        MaintenanceTask(type: .battery, deviceName: "AirCube", deviceId: "#VCF", room: "103", floor: "01", lastDone: Date().addingTimeInterval(-86400 * 30), frequency: "Replace every 6 months or if < 20%", levelPercentage: 8, iconName: "bolt.fill"),
        MaintenanceTask(type: .battery, deviceName: "AirCube", deviceId: "#VCD", room: "123", floor: "01", lastDone: Date().addingTimeInterval(-86400 * 45), frequency: "Replace every 6 months or if < 20%", levelPercentage: 11, iconName: "bolt.fill"),
        MaintenanceTask(type: .battery, deviceName: "AirCube", deviceId: "#VAA", room: "193", floor: "01", lastDone: Date().addingTimeInterval(-86400 * 60), frequency: "Replace every 6 months or if < 20%", levelPercentage: 8, iconName: "bolt.fill"),
        MaintenanceTask(type: .battery, deviceName: "AirCube", deviceId: "#VBB", room: "133", floor: "01", lastDone: Date().addingTimeInterval(-86400 * 70), frequency: "Replace every 6 months or if < 20%", levelPercentage: 6, iconName: "bolt.fill"),
        MaintenanceTask(type: .battery, deviceName: "AirCube", deviceId: "#VCC", room: "143", floor: "01", lastDone: Date().addingTimeInterval(-86400 * 80), frequency: "Replace every 6 months or if < 20%", levelPercentage: 18, iconName: "bolt.fill")
    ]
    
    // MARK: - Cartridge Tasks
    static let cartridgeTasks: [MaintenanceTask] = [
        MaintenanceTask(type: .cartridge, deviceName: "Dove%83", deviceId: "", room: "103", floor: "01", lastDone: Date().addingTimeInterval(-86400 * 15), frequency: "Replace every 200 hrs of use", levelPercentage: 8, iconName: "air.purifier"),
        MaintenanceTask(type: .cartridge, deviceName: "Frangrance Level 5%", deviceId: "", room: "123", floor: "01", lastDone: Date().addingTimeInterval(-86400 * 20), frequency: "Replace every 200 hrs of use", levelPercentage: 5, iconName: "air.purifier"),
        MaintenanceTask(type: .cartridge, deviceName: "Dove 683", deviceId: "", room: "193", floor: "01", lastDone: Date().addingTimeInterval(-86400 * 25), frequency: "Replace every 200 hrs of use", levelPercentage: 8, iconName: "air.purifier"),
        MaintenanceTask(type: .cartridge, deviceName: "Frangrance Level 8%", deviceId: "", room: "133", floor: "01", lastDone: Date().addingTimeInterval(-86400 * 30), frequency: "Replace every 200 hrs of use", levelPercentage: 8, iconName: "air.purifier")
    ]
    
    // MARK: - Maintenance History
    static let maintenanceHistory: [MaintenanceRecord] = [
        MaintenanceRecord(deviceName: "AirCube", deviceType: .airCube, room: "103", floor: "01", taskPerformed: "Cleaning Completed", date: Date(), performedBy: "John D. (Housekeeping)"),
        MaintenanceRecord(deviceName: "AirCube", deviceType: .airCube, room: "104", floor: "01", taskPerformed: "Battery Replaced (+Cleaning Completed)", date: Date().addingTimeInterval(-3600), performedBy: "John D. (Housekeeping)"),
        MaintenanceRecord(deviceName: "AirSeat", deviceType: .airSeat, room: "05", floor: "02", taskPerformed: "Cleaning Completed", date: Date().addingTimeInterval(-7200), performedBy: "Sarah M. (Housekeeping)"),
        MaintenanceRecord(deviceName: "AirCube", deviceType: .airCube, room: "106", floor: "01", taskPerformed: "Cartridge Replaced", date: Date().addingTimeInterval(-10800), performedBy: "John D. (Housekeeping)"),
        MaintenanceRecord(deviceName: "AirSeat", deviceType: .airSeat, room: "12", floor: "02", taskPerformed: "Cleaning Completed", date: Date().addingTimeInterval(-86400), performedBy: "Mike R. (Housekeeping)")
    ]
    
    // MARK: - Location History
    static let locationHistory: [LocationHistory] = [
        LocationHistory(time: "11:00 AM", location: "Lobby exit"),
        LocationHistory(time: "11:20 AM", location: "Hallway B"),
        LocationHistory(time: "11:45 AM", location: "Room 102 (Assigned)")
    ]
    
    // MARK: - FAQs
    static let faqs: [FAQItem] = [
        FAQItem(question: "What does \"Service Due\" mean?", answer: "It means a scheduled task like battery swap, cartridge change, or cleaning is approaching or overdue."),
        FAQItem(question: "How do I filter devices by floor or type?", answer: "You can use the filter button on the Devices or Dashboard screens."),
        FAQItem(question: "How do I change the app language?", answer: "Go to Profile -> Settings -> Language to select your preferred language."),
        FAQItem(question: "How do I contact support?", answer: "In the Profile menu, select 'Contact Us' to send a message to our support team."),
        FAQItem(question: "How do I report a device that's missing?", answer: "Navigate to the Device Detail screen and select 'Report Suspicious Activity'."),
        FAQItem(question: "When should I replace the fragrance cartridge?", answer: "The app will notify you when the levels are low, typically every 200 hours of use.")
    ]
    
    // MARK: - Current User
    static let currentUser = UserProfile(name: "Alicegomez", email: "alicegomez1234567@gmail.com")
    
    // MARK: - Issue Types for Reporting
    static let issueTypes: [String] = [
        "No refill available",
        "Device malfunction",
        "Connectivity issue",
        "Physical damage",
        "Other"
    ]
}

