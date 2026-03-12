//
//  VPNViewModel.swift
//  SportData-Demo
//
//  Created by Piankevich Vasilii on 12.03.2026.
//

import SwiftUI
import Combine

@MainActor
final class VPNViewModel: ObservableObject {
    @Published var connectionState: VPNConnectionState = .disconnected
    @Published var selectedServer: String
    @Published var serverMessage: String?

    let servers = ["Germany", "USA", "Japan", "Netherlands"]

    private var connectionTask: Task<Void, Never>?
    private var messageTask: Task<Void, Never>?

    init() {
        self.selectedServer = servers[0]
    }

    var actionTitle: String {
        connectionState == .connected ? "Disconnect" : "Connect"
    }

    var isConnecting: Bool {
        connectionState == .connecting
    }

    var sideStatusText: String {
        switch connectionState {
        case .disconnected:
            return "Idle"
        case .connecting:
            return "Loading..."
        case .connected:
            return "Protected"
        }
    }

    func toggleConnection() {
        switch connectionState {
        case .disconnected:
            connect()
        case .connected:
            disconnect()
        case .connecting:
            break
        }
    }

    func selectServer(_ server: String) {
        guard server != selectedServer else {
            return
        }

        switch connectionState {
        case .disconnected:
            selectedServer = server
            clearMessage()
        case .connecting:
            showMessage("Please wait until connection is complete before changing server.")
        case .connected:
            showMessage("Disconnect first to change the server.")
        }
    }

    private func connect() {
        connectionTask?.cancel()
        clearMessage()
        connectionState = .connecting

        connectionTask = Task { [weak self] in
            try? await Task.sleep(for: .seconds(2))
            guard let self, !Task.isCancelled else {
                return
            }

            self.connectionState = .connected
            self.connectionTask = nil
        }
    }

    private func disconnect() {
        connectionTask?.cancel()
        connectionTask = nil
        connectionState = .disconnected
        clearMessage()
    }

    private func showMessage(_ text: String) {
        messageTask?.cancel()
        serverMessage = text

        messageTask = Task { [weak self] in
            try? await Task.sleep(for: .seconds(3))
            guard let self, !Task.isCancelled else {
                return
            }

            self.serverMessage = nil
            self.messageTask = nil
        }
    }

    private func clearMessage() {
        messageTask?.cancel()
        messageTask = nil
        serverMessage = nil
    }
}
