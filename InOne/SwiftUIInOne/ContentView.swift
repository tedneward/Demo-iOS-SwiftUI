import SwiftUI
import Playgrounds

struct ContentView: View {
    // MARK: - State

    @State private var name = ""
    @State private var password = ""
    @State private var notes = ""

    @State private var enabled = true
    @State private var notifications = false
    @State private var darkMode = false

    @State private var volume = 0.75
    @State private var quantity = 3

    @State private var selectedColor = "Blue"
    @State private var selectedSize = "Medium"

    @State private var selectedDate = Date()
    @State private var selectedTime = Date()

    @State private var progress = 0.65

    @State private var showingAlert = false
    @State private var showingSheet = false
    @State private var showingConfirmation = false

    @State private var selectedTab = 0

    // MARK: - Body

    var body: some View {
        TabView(selection: $selectedTab) {
            NavigationStack {
                Form {
                    identitySection
                    textInputSection
                    buttonsSection
                    toggleSection
                    numericSection
                    pickerSection
                    dateSection
                    progressSection
                    disclosureSection
                }
                .navigationTitle("SwiftUI In One Screen")
                .toolbar {
                    ToolbarItem(placement: .topBarTrailing) {
                        Button("Reset") {
                            reset()
                        }
                    }
                }
                .alert("Hello, \(name.isEmpty ? "World" : name)!", isPresented: $showingAlert) {
                    Button("OK", role: .cancel) {}
                } message: {
                    Text("This is a SwiftUI alert.")
                }
                .sheet(isPresented: $showingSheet) {
                    DetailSheet()
                }
                .confirmationDialog(
                    "Are you sure?",
                    isPresented: $showingConfirmation,
                    titleVisibility: .visible
                ) {
                    Button("Delete", role: .destructive) {
                        // Perform destructive action.
                    }

                    Button("Cancel", role: .cancel) {}
                }
            }
            .tabItem {
                Label("Controls", systemImage: "slider.horizontal.3")
            }
            .tag(0)

            SettingsView()
                .tabItem {
                    Label("Settings", systemImage: "gear")
                }
                .tag(1)
        }
        .preferredColorScheme(darkMode ? .dark : .light)
    }

    // MARK: - Sections

    private var identitySection: some View {
        Section("Identity") {
            HStack {
                Image(systemName: "person.circle.fill")
                    .font(.largeTitle)
                    .foregroundStyle(.blue)

                VStack(alignment: .leading) {
                    Text(name.isEmpty ? "Anonymous User" : name)
                        .font(.headline)

                    Text(enabled ? "Enabled" : "Disabled")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }

                Spacer()
            }
        }
    }

    private var textInputSection: some View {
        Section("Text Input") {
            TextField("Name", text: $name)
                .textInputAutocapitalization(.words)

            SecureField("Password", text: $password)

            TextField(
                "Notes",
                text: $notes,
                axis: .vertical
            )
            .lineLimit(3...6)

            Text("Character count: \(notes.count)")
                .font(.caption)
                .foregroundStyle(.secondary)
        }
    }

    private var buttonsSection: some View {
        Section("Buttons") {
            Button {
                showingAlert = true
            } label: {
                Label("Show Alert", systemImage: "exclamationmark.bubble")
            }

            Button {
                showingSheet = true
            } label: {
                Label("Show Sheet", systemImage: "rectangle.portrait.and.arrow.right")
            }

            Button {
                showingConfirmation = true
            } label: {
                Label("Confirmation Dialog", systemImage: "trash")
            }
            .foregroundStyle(.red)

            Button {
                withAnimation {
                    progress = min(progress + 0.1, 1.0)
                }
            } label: {
                Label("Increase Progress", systemImage: "plus")
            }
            .buttonStyle(.borderedProminent)
        }
    }

    private var toggleSection: some View {
        Section("Toggles") {
            Toggle("Enabled", isOn: $enabled)

            Toggle("Notifications", isOn: $notifications)

            Toggle("Dark Mode", isOn: $darkMode)

            if notifications {
                Label(
                    "Notifications are enabled",
                    systemImage: "bell.fill"
                )
                .foregroundStyle(.green)
            }
        }
    }

    private var numericSection: some View {
        Section("Numeric Controls") {
            VStack(alignment: .leading) {
                HStack {
                    Text("Volume")

                    Spacer()

                    Text("\(Int(volume * 100))%")
                        .monospacedDigit()
                        .foregroundStyle(.secondary)
                }

                Slider(
                    value: $volume,
                    in: 0...1
                )
            }

            Stepper(
                "Quantity: \(quantity)",
                value: $quantity,
                in: 0...10
            )

            HStack {
                Text("Quantity")

                Spacer()

                TextField(
                    "Quantity",
                    value: $quantity,
                    format: .number
                )
                .keyboardType(.numberPad)
                .multilineTextAlignment(.trailing)
                .frame(width: 60)
            }
        }
    }

    private var pickerSection: some View {
        Section("Pickers") {
            Picker("Color", selection: $selectedColor) {
                Text("Red").tag("Red")
                Text("Green").tag("Green")
                Text("Blue").tag("Blue")
                Text("Purple").tag("Purple")
            }

            Picker("Size", selection: $selectedSize) {
                Text("Small").tag("Small")
                Text("Medium").tag("Medium")
                Text("Large").tag("Large")
            }
            .pickerStyle(.segmented)

            Menu {
                Button("Red") {
                    selectedColor = "Red"
                }

                Button("Green") {
                    selectedColor = "Green"
                }

                Button("Blue") {
                    selectedColor = "Blue"
                }

                Divider()

                Button("Reset") {
                    selectedColor = "Blue"
                }
            } label: {
                HStack {
                    Text("Color Menu")

                    Spacer()

                    Text(selectedColor)
                        .foregroundStyle(.secondary)

                    Image(systemName: "chevron.up.chevron.down")
                        .font(.caption)
                }
            }
        }
    }

    private var dateSection: some View {
        Section("Date & Time") {
            DatePicker(
                "Date",
                selection: $selectedDate,
                displayedComponents: .date
            )

            DatePicker(
                "Time",
                selection: $selectedTime,
                displayedComponents: .hourAndMinute
            )

            DatePicker(
                "Date & Time",
                selection: $selectedDate
            )
        }
    }

    private var progressSection: some View {
        Section("Progress") {
            VStack(alignment: .leading, spacing: 8) {
                HStack {
                    Text("Progress")

                    Spacer()

                    Text("\(Int(progress * 100))%")
                        .monospacedDigit()

                    Spacer()
                    
                    Stepper("",
                        value: $progress,
                        in: 0.0...1.0,
                        step: 0.01
                    )
                }

                ProgressView(value: progress)

                ProgressView("Indeterminate")

                Button("Reset Progress") {
                    withAnimation {
                        progress = 0
                    }
                }
            }
        }
    }

    private var disclosureSection: some View {
        Section("More Controls") {
            DisclosureGroup("Advanced Options") {
                VStack(alignment: .leading, spacing: 12) {
                    Text("Advanced settings")

                    Toggle("Option A", isOn: .constant(true))
                    Toggle("Option B", isOn: .constant(false))

                    Button("Perform Advanced Operation") {
                        // Action
                        print("We performed an advanced operation")
                    }
                }
                .padding(.vertical, 8)
            }

            LabeledContent("Selected Color") {
                Text(selectedColor)
            }

            LabeledContent("Selected Size") {
                Text(selectedSize)
            }

            LabeledContent("Volume") {
                Text("\(Int(volume * 100))%")
            }
        }
    }

    // MARK: - Reset

    private func reset() {
        name = ""
        password = ""
        notes = ""

        enabled = true
        notifications = false
        darkMode = false

        volume = 0.75
        quantity = 3

        selectedColor = "Blue"
        selectedSize = "Medium"

        selectedDate = Date()
        selectedTime = Date()

        progress = 0.65
    }
}

// MARK: - Sheet

struct DetailSheet: View {
    @Environment(\.dismiss) private var dismiss

    @State private var selectedOption = false

    var body: some View {
        NavigationStack {
            Form {
                Section("Sheet Content") {
                    Text("This view is presented as a sheet.")

                    Toggle(
                        "Sheet Option",
                        isOn: $selectedOption
                    )

                    Button("Done") {
                        dismiss()
                    }
                }
            }
            .navigationTitle("Detail")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Done") {
                        dismiss()
                    }
                }
            }
        }
        .presentationDetents([.medium, .large])
    }
}

// MARK: - Settings

struct SettingsView: View {
    @State private var biometricAuthentication = true
    @State private var automaticUpdates = true
    @State private var analytics = false

    var body: some View {
        NavigationStack {
            List {
                Section("Security") {
                    Toggle(
                        "Face ID / Touch ID",
                        isOn: $biometricAuthentication
                    )

                    NavigationLink("Passcode") {
                        PasscodeView()
                    }
                }

                Section("Application") {
                    Toggle(
                        "Automatic Updates",
                        isOn: $automaticUpdates
                    )

                    Toggle(
                        "Analytics",
                        isOn: $analytics
                    )
                }

                Section("About") {
                    LabeledContent("Version", value: "1.0.0")
                    LabeledContent("Build", value: "1")

                    Link(
                        "Apple Developer",
                        destination: URL(
                            string: "https://developer.apple.com"
                        )!
                    )
                }
            }
            .navigationTitle("Settings")
        }
    }
}

// MARK: - Passcode

struct PasscodeView: View {
    @State private var passcode = ""

    var body: some View {
        Form {
            Section("Passcode") {
                SecureField(
                    "Passcode",
                    text: $passcode
                )
                .keyboardType(.numberPad)

                Text("Enter your passcode.")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
        }
        .navigationTitle("Passcode")
    }
}

// MARK: - Preview

#Preview {
    ContentView()
}
