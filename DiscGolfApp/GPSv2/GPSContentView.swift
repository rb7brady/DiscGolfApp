//
//  ContentView.swift
//  DiscGolfApp
//
//  Created by Ryan Brady on 11/29/25.
//


import SwiftUI
import CoreLocation

struct GPSContentView: View {
    @StateObject private var locationManager = GPSLocationManager()
    
    @State private var startLocation: CLLocation?
    @State private var throwsList: [ThrowRecord] = []
    @State private var showingLocationDetails = false
    
    var body: some View {
        NavigationView {
            VStack(spacing: 16) {
                // Authorization / status
                Group {
                    switch locationManager.authorizationStatus {
                    case .notDetermined:
                        Button("Enable Location") {
                            locationManager.requestAuthorization()
                        }
                        .padding()

                    case .denied, .restricted:
                        Text("Location access denied. Enable it in Settings to measure throws.")
                            .foregroundColor(.red)
                            .multilineTextAlignment(.center)
                            .padding()

                    default:
                        if let loc = locationManager.currentLocation, loc.horizontalAccuracy > 0 && loc.horizontalAccuracy < 5 {
                            Text("Current: \(loc.coordinate.latitude, specifier: "%.8f"), \(loc.coordinate.longitude, specifier: "%.8f")")
                                .font(.caption.monospacedDigit())
                                .foregroundColor(.secondary)
                        } else {
                            Text("Getting GPS fix…")
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                        
                        Button("Show All Location Details") {
                            showingLocationDetails = true
                        }
                        .disabled(locationManager.currentLocation == nil)
                    }
                }

                Divider()

                // Start point status
                if let start = startLocation {
                    VStack(spacing: 4) {
                        Text("Start point set")
                            .font(.headline)
                        Text("\(start.coordinate.latitude, specifier: "%.6f"), \(start.coordinate.longitude, specifier: "%.6f")")
                            .font(.caption.monospacedDigit())
                            .foregroundColor(.secondary)
                    }
                } else {
                    Text("No start point set")
                        .foregroundColor(.secondary)
                }

                // Buttons
                HStack(spacing: 16) {
                    Button {
                        if let current = locationManager.currentLocation, current.horizontalAccuracy > 0 && current.horizontalAccuracy < 5 {
                            startLocation = current
                        }
                    } label: {
                        Text("Set Start Point")
                            .frame(maxWidth: .infinity)
                    }
                    .buttonStyle(.borderedProminent)
                    .disabled(locationManager.currentLocation == nil)

                    Button {
                        saveThrow()
                    } label: {
                        Text("Save Throw")
                            .frame(maxWidth: .infinity)
                    }
                    .buttonStyle(.bordered)
                    .disabled(startLocation == nil || locationManager.currentLocation == nil)
                }
                .padding(.horizontal)

                // Current distance live (not saved yet)
                if let liveDistance = liveDistanceFromStart {
                    VStack(spacing: 4) {
                        Text("Live Distance")
                            .font(.subheadline)
                        Text("\(liveDistance.meters, specifier: "%.1f") m  •  \(liveDistance.feet, specifier: "%.1f") ft")
                            .font(.title3.monospacedDigit())
                    }
                    .padding(.top, 4)
                }

                Divider()
                
                // List of saved throws
                List {
                    ForEach(throwsList.indices, id: \.self) { index in
                        let record = throwsList[index]
                        HStack {
                            VStack(alignment: .leading) {
                                Text("Throw \(throwsList.count - index)")
                                    .font(.headline)
                                Text(record.timestamp.formatted(date: .omitted, time: .shortened))
                                    .font(.caption)
                                    .foregroundColor(.secondary)
                            }
                            Spacer()
                            VStack(alignment: .trailing) {
                                Text("\(record.distanceMeters, specifier: "%.1f") m")
                                Text("\(record.distanceFeet, specifier: "%.1f") ft")
                                    .foregroundColor(.secondary)
                            }
                            .font(.body.monospacedDigit())
                        }
                    }
                    .onDelete { indices in
                        throwsList.remove(atOffsets: indices)
                    }
                }
            }
            .navigationTitle("Disc Golf Distance")
            .onAppear {
                locationManager.requestAuthorization()
            }
            .sheet(isPresented: $showingLocationDetails) {
                LocationDetailView(location: locationManager.currentLocation)
            }
        }
    }
    
    // MARK: - Helpers
    
    private var liveDistanceFromStart: (meters: Double, feet: Double)? {
        guard let start = startLocation,
              let current = locationManager.currentLocation else { return nil }
        let meters = current.distance(from: start)
        let feet = meters * 3.28084
        return (meters, feet)
    }
    
    private func saveThrow() {
        guard let dist = liveDistanceFromStart else { return }
        let record = ThrowRecord(distanceMeters: dist.meters,
                                 distanceFeet: dist.feet,
                                 timestamp: Date())
        // Newest first
        throwsList.insert(record, at: 0)
    }
}

struct LocationDetailView: View {
    let location: CLLocation?
    
    var body: some View {
        NavigationView {
            Group {
                if let loc = location {
                    List {
                        Section(header: Text("Coordinates")) {
                            HStack {
                                Text("Latitude")
                                Spacer()
                                Text("\(loc.coordinate.latitude, specifier: "%.8f")")
                                    .monospacedDigit()
                            }
                            HStack {
                                Text("Longitude")
                                Spacer()
                                Text("\(loc.coordinate.longitude, specifier: "%.8f")")
                                    .monospacedDigit()
                            }
                            HStack {
                                Text("Altitude")
                                Spacer()
                                Text("\(loc.altitude, specifier: "%.2f") m")
                                    .monospacedDigit()
                            }
                        }
                        
                        Section(header: Text("Accuracy")) {
                            HStack {
                                Text("Horizontal Accuracy")
                                Spacer()
                                Text("\(loc.horizontalAccuracy, specifier: "%.2f") m")
                                    .monospacedDigit()
                            }
                            HStack {
                                Text("Vertical Accuracy")
                                Spacer()
                                Text("\(loc.verticalAccuracy, specifier: "%.2f") m")
                                    .monospacedDigit()
                            }
                        }
                        
                        Section(header: Text("Movement")) {
                            HStack {
                                Text("Speed")
                                Spacer()
                                if loc.speed >= 0 {
                                    Text("\(loc.speed, specifier: "%.2f") m/s")
                                        .monospacedDigit()
                                } else {
                                    Text("N/A")
                                }
                            }
                            HStack {
                                Text("Course")
                                Spacer()
                                if loc.course >= 0 {
                                    Text("\(loc.course, specifier: "%.2f")°")
                                        .monospacedDigit()
                                } else {
                                    Text("N/A")
                                }
                            }
                        }
                        
                        Section(header: Text("Timestamp")) {
                            Text(loc.timestamp.formatted(date: .numeric, time: .standard))
                                .monospacedDigit()
                        }
                    }
                } else {
                    Text("No location data available.")
                        .foregroundColor(.secondary)
                        .padding()
                }
            }
            .navigationTitle("Location Details")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}
