//
//  VPNConnectionState.swift
//  SportData-Demo
//
//  Created by Piankevich Vasilii on 12.03.2026.
//

import SwiftUI

enum VPNConnectionState {
    case disconnected
    case connecting
    case connected

    var title: String {
        switch self {
        case .disconnected:
            return "Disconnected"
        case .connecting:
            return "Connecting"
        case .connected:
            return "Connected"
        }
    }

    var message: String {
        switch self {
        case .disconnected:
            return "Your traffic is not protected."
        case .connecting:
            return "Establishing secure tunnel..."
        case .connected:
            return "Protected via selected VPN server."
        }
    }

    var iconName: String {
        switch self {
        case .disconnected:
            return "xmark.shield"
        case .connecting:
            return "network"
        case .connected:
            return "checkmark.shield"
        }
    }

    var tintColor: Color {
        switch self {
        case .disconnected:
            return .red
        case .connecting:
            return .orange
        case .connected:
            return .green
        }
    }
}
