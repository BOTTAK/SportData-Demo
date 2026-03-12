//
//  ContentView.swift
//  SportData-Demo
//
//  Created by Piankevich Vasilii on 12.03.2026.
//

import SwiftUI

struct ContentView: View {
    @StateObject private var viewModel = VPNViewModel()

    var body: some View {
        VStack(spacing: 0) {
            Text("VPN Connect")
                .font(.headline)
                .padding(.top, 10)
                .padding(.bottom, 8)

            statusRow
                .padding(.horizontal, 22)
                .padding(.bottom, 10)

            Divider()

            HStack(alignment: .top, spacing: 28) {
                leftPanel
                connectPanel
            }
            .padding(.horizontal, 20)
            .padding(.vertical, 16)

            Divider()

            footerActions
                .padding(.horizontal, 14)
                .padding(.vertical, 10)
        }
        .frame(minWidth: 820, minHeight: 580)
        .background(Color(nsColor: .windowBackgroundColor))
    }

    private var statusRow: some View {
        HStack {
            Text(viewModel.connectionState.title)
                .font(.title3.weight(.semibold))
                .foregroundStyle(viewModel.connectionState.tintColor)

            Spacer()

            if viewModel.isConnecting {
                HStack(spacing: 8) {
                    ProgressView()
                        .controlSize(.small)
                    Text(viewModel.sideStatusText)
                        .foregroundStyle(.secondary)
                }
            } else {
                Text(viewModel.sideStatusText)
                    .foregroundStyle(.secondary)
            }
        }
    }

    private var leftPanel: some View {
        VStack(alignment: .leading, spacing: 14) {
            mapPreview

            Text("Select Server:")
                .font(.headline)

            VStack(spacing: 7) {
                ForEach(viewModel.servers, id: \.self) { server in
                    Button {
                        viewModel.selectServer(server)
                    } label: {
                        Text(server)
                            .font(.body.weight(.medium))
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 7)
                    }
                    .buttonStyle(ServerButtonStyle(isSelected: viewModel.selectedServer == server))
                }
            }

            if let message = viewModel.serverMessage {
                Text(message)
                    .font(.caption)
                    .foregroundStyle(.orange)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
        .frame(width: 260, alignment: .leading)
    }

    private var mapPreview: some View {
        RoundedRectangle(cornerRadius: 8, style: .continuous)
            .fill(Color(nsColor: .controlBackgroundColor))
            .overlay {
                VStack(spacing: 8) {
                    Image(systemName: "globe.europe.africa.fill")
                        .font(.system(size: 58))
                        .foregroundStyle(Color.secondary.opacity(0.55))
                    Text("Network map")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
            }
            .overlay(
                RoundedRectangle(cornerRadius: 8, style: .continuous)
                    .stroke(Color(nsColor: .separatorColor).opacity(0.3), lineWidth: 1)
            )
            .frame(height: 140)
    }

    private var connectPanel: some View {
        VStack {
            Spacer(minLength: 10)

            Button(action: viewModel.toggleConnection) {
                ZStack {
                    Circle()
                        .fill(buttonGradient)
                        .shadow(color: .black.opacity(0.14), radius: 8, x: 0, y: 5)

                    VStack(spacing: 10) {
                        Text(viewModel.actionTitle.uppercased())
                            .font(.system(size: 44, weight: .bold, design: .rounded))
                            .minimumScaleFactor(0.55)
                            .lineLimit(1)
                    }
                    .foregroundStyle(.white)
                }
            }
            .buttonStyle(.plain)
            .frame(width: 340, height: 340)
            .disabled(viewModel.isConnecting)

            Spacer()
        }
    }

    private var buttonGradient: LinearGradient {
        switch viewModel.connectionState {
        case .disconnected, .connecting:
            return LinearGradient(colors: [Color.green.opacity(0.96), Color.green.opacity(0.82)], startPoint: .topLeading, endPoint: .bottomTrailing)
        case .connected:
            return LinearGradient(colors: [Color.red.opacity(0.92), Color.red.opacity(0.75)], startPoint: .topLeading, endPoint: .bottomTrailing)
        }
    }

    private var footerActions: some View {
        HStack {
            Button {
                // Stub for further implementation
            } label: {
                Text("Settings")
            }
            .buttonStyle(.bordered)

            Spacer()

            Button {
                // Stub for further implementation
            } label: {
                Text("Help")
            }
            .buttonStyle(.borderedProminent)
        }
    }
}

private struct ServerButtonStyle: ButtonStyle {
    let isSelected: Bool

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .foregroundStyle(isSelected ? Color.accentColor : Color.primary)
            .background(
                RoundedRectangle(cornerRadius: 6, style: .continuous)
                    .fill(isSelected ? Color.accentColor.opacity(0.12) : Color(nsColor: .controlBackgroundColor))
            )
            .overlay(
                RoundedRectangle(cornerRadius: 6, style: .continuous)
                    .stroke(isSelected ? Color.accentColor.opacity(0.65) : Color(nsColor: .separatorColor).opacity(0.35), lineWidth: 1)
            )
            .opacity(configuration.isPressed ? 0.85 : 1)
    }
}

#Preview {
    ContentView()
}
