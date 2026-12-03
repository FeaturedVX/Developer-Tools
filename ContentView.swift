import SwiftUI

struct ContentView: View {
    @AppStorage("appTitle") private var appTitle: String = "Apps"
    @AppStorage("selectedIcon") private var selectedIcon: String = "Default"
    @AppStorage("stealthPreset") private var stealthPreset: String = "Нет"
    
    @State private var customNameInput: String = ""
    @State private var statusAlert: String = ""
    @State private var showAlert: Bool = false

    let presets = [
        ("Нет", "Apps", "Default"),
        ("Калькулятор", "Калькулятор", "AltIcon1"),
        ("Заметки", "Заметки", "AltIcon2"),
        ("Системный", "Настройки", "AltIcon3")
    ]

    var body: some View {
        TabView {
            NavigationView {
                ZStack {
                    Color.black.ignoresSafeArea()
                    
                    VStack(spacing: 16) {
                        if stealthPreset != "Нет" {
                            HStack {
                                Image(systemName: "eye.slash.fill")
                                    .foregroundColor(.purple)
                                Text("Режим маскировки: \(stealthPreset)")
                                    .font(.caption)
                                    .foregroundColor(.gray)
                                Spacer()
                            }
                            .padding(.horizontal)
                        }

                        VStack(spacing: 12) {
                            Image(systemName: "square.stack.3d.up.slash")
                                .font(.system(size: 48))
                                .foregroundColor(.gray)
                            Text("Нет установленных пакетов")
                                .font(.headline)
                                .foregroundColor(.white)
                            Text("Нажмите +, чтобы импортировать файл")
                                .font(.caption)
                                .foregroundColor(.gray)
                        }
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                    }
                }
                .navigationTitle(appTitle)
                .toolbar {
                    ToolbarItem(placement: .navigationBarTrailing) {
                        Button(action: {
                            statusAlert = "Функция импорта в разработке"
                            showAlert = true
                        }) {
                            Image(systemName: "plus")
                                .foregroundColor(.purple)
                        }
                    }
                }
            }
            .tabItem {
                Label("Apps", systemImage: "square.grid.2x2.fill")
            }

            NavigationView {
                ZStack {
                    Color.black.ignoresSafeArea()
                    
                    Form {
                        Section(header: Text("Иконка приложения").foregroundColor(.gray)) {
                            HStack(spacing: 20) {
                                IconChoiceButton(title: "Иконка 1", iconName: "AltIcon1", color: .purple, selected: $selectedIcon) {
                                    changeAppIcon(to: "AltIcon1")
                                }
                                IconChoiceButton(title: "Иконка 2", iconName: "AltIcon2", color: .blue, selected: $selectedIcon) {
                                    changeAppIcon(to: "AltIcon2")
                                }
                                IconChoiceButton(title: "Иконка 3", iconName: "AltIcon3", color: .green, selected: $selectedIcon) {
                                    changeAppIcon(to: "AltIcon3")
                                }
                            }
                            .padding(.vertical, 8)
                            
                            Button("Сбросить на стандартную") {
                                changeAppIcon(to: nil)
                                selectedIcon = "Default"
                            }
                            .foregroundColor(.red)
                        }
                        .listRowBackground(Color(white: 0.12))

                        Section(header: Text("Имя в заголовке").foregroundColor(.gray)) {
                            HStack {
                                TextField("Введите новое имя...", text: $customNameInput)
                                    .foregroundColor(.white)
                                Button("Применить") {
                                    if !customNameInput.isEmpty {
                                        appTitle = customNameInput
                                        customNameInput = ""
                                    }
                                }
                                .foregroundColor(.purple)
                            }
                        }
                        .listRowBackground(Color(white: 0.12))

                        Section(header: Text("Маскировка под приложение").foregroundColor(.gray),
                                footer: Text("Меняет внутренний заголовок и иконку под выбранное системное приложение.").foregroundColor(.gray)) {
                            ForEach(presets, id: \.0) { preset in
                                Button(action: {
                                    stealthPreset = preset.0
                                    appTitle = preset.1
                                    if preset.2 == "Default" {
                                        changeAppIcon(to: nil)
                                    } else {
                                        changeAppIcon(to: preset.2)
                                    }
                                    selectedIcon = preset.2
                                }) {
                                    HStack {
                                        Text(preset.0)
                                            .foregroundColor(.white)
                                        Spacer()
                                        if stealthPreset == preset.0 {
                                            Image(systemName: "checkmark")
                                                .foregroundColor(.purple)
                                        }
                                    }
                                }
                            }
                        }
                        .listRowBackground(Color(white: 0.12))
                    }
                    .scrollContentBackground(.hidden)
                }
                .navigationTitle("Settings")
            }
            .tabItem {
                Label("Settings", systemImage: "gearshape.fill")
            }
        }
        .accentColor(.purple)
        .alert(isPresented: $showAlert) {
            Alert(title: Text("Инфо"), message: Text(statusAlert), dismissButton: .default(Text("ОК")))
        }
    }

    func changeAppIcon(to iconName: String?) {
        guard UIApplication.shared.supportsAlternateIcons else { return }
        UIApplication.shared.setAlternateIconName(iconName) { error in
            if let error = error {
                statusAlert = "Ошибка смены иконки: \(error.localizedDescription)"
                showAlert = true
            } else {
                selectedIcon = iconName ?? "Default"
            }
        }
    }
}

struct IconChoiceButton: View {
    let title: String
    let iconName: String
    let color: Color
    @Binding var selected: String
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            VStack {
                RoundedRectangle(cornerRadius: 14)
                    .fill(color.opacity(0.3))
                    .frame(width: 60, height: 60)
                    .overlay(
                        Image(systemName: "app.fill")
                            .font(.title)
                            .foregroundColor(color)
                    )
                    .overlay(
                        RoundedRectangle(cornerRadius: 14)
                            .stroke(selected == iconName ? Color.white : Color.clear, lineWidth: 2)
                    )
                Text(title)
                    .font(.caption2)
                    .foregroundColor(.white)
            }
        }
        .buttonStyle(PlainButtonStyle())
        .frame(maxWidth: .infinity)
    }
}
