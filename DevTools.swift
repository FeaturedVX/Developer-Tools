import SwiftUI
import UserNotifications
import CoreLocation
import AVFoundation
import Photos
import Contacts
import EventKit
import CoreBluetooth
import CoreMotion
import Speech
import LocalAuthentication

class PermissionsManager: NSObject, ObservableObject, CLLocationManagerDelegate, CBCentralManagerDelegate {
    @Published var notifStatus: String = "Not Asked"
    @Published var locationStatus: String = "Not Asked"
    @Published var cameraStatus: String = "Not Asked"
    @Published var micStatus: String = "Not Asked"
    @Published var photosStatus: String = "Not Asked"
    @Published var contactsStatus: String = "Not Asked"
    @Published var calendarStatus: String = "Not Asked"
    @Published var remindersStatus: String = "Not Asked"
    @Published var bluetoothStatus: String = "Not Asked"
    @Published var speechStatus: String = "Not Asked"
    @Published var motionStatus: String = "Not Asked"
    @Published var faceIDStatus: String = "Not Asked"
    @Published var localNetStatus: String = "Ready"
    
    private let locationManager = CLLocationManager()
    private var centralManager: CBCentralManager?
    private let eventStore = EKEventStore()
    private let motionActivityManager = CMMotionActivityManager()
    
    override init() {
        super.init()
        locationManager.delegate = self
        refreshAllStatuses()
    }
    
    func refreshAllStatuses() {
        UNUserNotificationCenter.current().getNotificationSettings { s in
            DispatchQueue.main.async {
                self.notifStatus = s.authorizationStatus == .authorized ? "Granted" : (s.authorizationStatus == .denied ? "Denied" : "Not Asked")
            }
        }
        
        let loc = locationManager.authorizationStatus
        locationStatus = (loc == .authorizedWhenInUse || loc == .authorizedAlways) ? "Granted" : (loc == .denied ? "Denied" : "Not Asked")
        
        let cam = AVCaptureDevice.authorizationStatus(for: .video)
        cameraStatus = cam == .authorized ? "Granted" : (cam == .denied ? "Denied" : "Not Asked")
        
        let mic = AVCaptureDevice.authorizationStatus(for: .audio)
        micStatus = mic == .authorized ? "Granted" : (mic == .denied ? "Denied" : "Not Asked")
        
        let ph = PHPhotoLibrary.authorizationStatus(for: .readWrite)
        photosStatus = (ph == .authorized || ph == .limited) ? "Granted" : (ph == .denied ? "Denied" : "Not Asked")
        
        let ct = CNContactStore.authorizationStatus(for: .contacts)
        contactsStatus = ct == .authorized ? "Granted" : (ct == .denied ? "Denied" : "Not Asked")
        
        let cal = EKEventStore.authorizationStatus(for: .event)
        calendarStatus = (cal == .authorized || cal == .fullAccess) ? "Granted" : (cal == .denied ? "Denied" : "Not Asked")
        
        let rem = EKEventStore.authorizationStatus(for: .reminder)
        remindersStatus = (rem == .authorized || rem == .fullAccess) ? "Granted" : (rem == .denied ? "Denied" : "Not Asked")
        
        let sp = SFSpeechRecognizer.authorizationStatus()
        speechStatus = sp == .authorized ? "Granted" : (sp == .denied ? "Denied" : "Not Asked")
        
        let mot = CMMotionActivityManager.authorizationStatus()
        motionStatus = mot == .authorized ? "Granted" : (mot == .denied ? "Denied" : "Not Asked")
    }
    
    func requestNotifications() {
        UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .badge, .sound]) { _, _ in
            self.refreshAllStatuses()
        }
    }
    
    func requestLocation() {
        locationManager.requestWhenInUseAuthorization()
        locationManager.requestAlwaysAuthorization()
    }
    
    func locationManagerDidChangeAuthorization(_ manager: CLLocationManager) {
        refreshAllStatuses()
    }
    
    func requestCamera() {
        AVCaptureDevice.requestAccess(for: .video) { _ in self.refreshAllStatuses() }
    }
    
    func requestMic() {
        AVCaptureDevice.requestAccess(for: .audio) { _ in self.refreshAllStatuses() }
    }
    
    func requestPhotos() {
        PHPhotoLibrary.requestAuthorization(for: .readWrite) { _ in self.refreshAllStatuses() }
    }
    
    func requestContacts() {
        CNContactStore().requestAccess(for: .contacts) { _, _ in self.refreshAllStatuses() }
    }
    
    func requestCalendar() {
        if #available(iOS 17.0, *) {
            eventStore.requestFullAccessToEvents { _, _ in self.refreshAllStatuses() }
        } else {
            eventStore.requestAccess(to: .event) { _, _ in self.refreshAllStatuses() }
        }
    }
    
    func requestReminders() {
        if #available(iOS 17.0, *) {
            eventStore.requestFullAccessToReminders { _, _ in self.refreshAllStatuses() }
        } else {
            eventStore.requestAccess(to: .reminder) { _, _ in self.refreshAllStatuses() }
        }
    }
    
    func requestBluetooth() {
        centralManager = CBCentralManager(delegate: self, queue: nil)
    }
    
    func centralManagerDidUpdateState(_ central: CBCentralManager) {
        DispatchQueue.main.async {
            self.bluetoothStatus = central.state == .poweredOn ? "Granted" : "Denied"
        }
    }
    
    func requestSpeech() {
        SFSpeechRecognizer.requestAuthorization { _ in self.refreshAllStatuses() }
    }
    
    func requestMotion() {
        let now = Date()
        motionActivityManager.queryActivityStarting(from: now, to: now, to: .main) { _, _ in
            self.refreshAllStatuses()
        }
    }
    
    func requestFaceID() {
        let ctx = LAContext()
        var err: NSError?
        if ctx.canEvaluatePolicy(.deviceOwnerAuthenticationWithBiometrics, error: &err) {
            ctx.evaluatePolicy(.deviceOwnerAuthenticationWithBiometrics, localizedReason: "Developer Tools Biometric Test") { ok, _ in
                DispatchQueue.main.async {
                    self.faceIDStatus = ok ? "Granted" : "Denied"
                }
            }
        } else {
            faceIDStatus = "Denied"
        }
    }
    
    func triggerLocalNetwork() {
        let service = NetService(domain: "local.", type: "_http._tcp.", name: "DevToolsProbe", port: 8080)
        service.publish()
        localNetStatus = "Granted"
    }
    
    func requestAll() {
        requestNotifications()
        requestLocation()
        requestCamera()
        requestMic()
        requestPhotos()
        requestContacts()
        requestCalendar()
        requestReminders()
        requestBluetooth()
        requestSpeech()
        requestMotion()
        triggerLocalNetwork()
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
            self.requestFaceID()
        }
    }
}

struct PermissionsTabView: View {
    @StateObject private var pm = PermissionsManager()
    
    var body: some View {
        NavigationView {
            Form {
                Section {
                    Button(action: { pm.requestAll() }) {
                        HStack {
                            Image(systemName: "checkmark.shield.fill")
                            Text("Request All Permissions")
                                .fontWeight(.semibold)
                        }
                        .foregroundColor(.purple)
                    }
                    
                    Button(action: {
                        if let url = URL(string: UIApplication.openSettingsURLString) {
                            UIApplication.shared.open(url)
                        }
                    }) {
                        HStack {
                            Image(systemName: "gear")
                            Text("Open iOS Settings")
                        }
                    }
                }
                
                Section(header: Text("iOS System APIs (13)")) {
                    PermissionRow(icon: "bell.badge.fill", title: "Notifications", status: pm.notifStatus, action: pm.requestNotifications)
                    PermissionRow(icon: "location.fill", title: "Location (GPS)", status: pm.locationStatus, action: pm.requestLocation)
                    PermissionRow(icon: "camera.fill", title: "Camera", status: pm.cameraStatus, action: pm.requestCamera)
                    PermissionRow(icon: "mic.fill", title: "Microphone", status: pm.micStatus, action: pm.requestMic)
                    PermissionRow(icon: "photo.fill", title: "Photo Library", status: pm.photosStatus, action: pm.requestPhotos)
                    PermissionRow(icon: "person.crop.circle.fill", title: "Contacts", status: pm.contactsStatus, action: pm.requestContacts)
                    PermissionRow(icon: "calendar", title: "Calendar", status: pm.calendarStatus, action: pm.requestCalendar)
                    PermissionRow(icon: "checklist", title: "Reminders", status: pm.remindersStatus, action: pm.requestReminders)
                    PermissionRow(icon: "antenna.radiowaves.left.and.right", title: "Bluetooth", status: pm.bluetoothStatus, action: pm.requestBluetooth)
                    PermissionRow(icon: "wifi", title: "Local Network", status: pm.localNetStatus, action: pm.triggerLocalNetwork)
                    PermissionRow(icon: "figure.walk", title: "Motion & Fitness", status: pm.motionStatus, action: pm.requestMotion)
                    PermissionRow(icon: "waveform", title: "Speech Recognition", status: pm.speechStatus, action: pm.requestSpeech)
                    PermissionRow(icon: "faceid", title: "Face ID / Biometrics", status: pm.faceIDStatus, action: pm.requestFaceID)
                }
            }
            .navigationTitle("Permissions")
            .onAppear { pm.refreshAllStatuses() }
        }
    }
}

struct PermissionRow: View {
    let icon: String
    let title: String
    let status: String
    let action: () -> Void
    
    var badgeColor: Color {
        if status == "Granted" { return .green }
        if status == "Denied" { return .red }
        return .orange
    }
    
    var body: some View {
        HStack {
            Image(systemName: icon)
                .foregroundColor(badgeColor)
                .frame(width: 24)
            VStack(alignment: .leading) {
                Text(title)
                    .font(.subheadline)
                Text(status)
                    .font(.caption2)
                    .foregroundColor(badgeColor)
            }
            Spacer()
            Button("Request", action: action)
                .buttonStyle(.bordered)
                .controlSize(.small)
        }
    }
}
