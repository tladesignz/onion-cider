//
//  PrivacySettingsSection.swift
//  Reynard
//
//  Created by Minh Ton on 18/6/26.
//

import UIKit
import IPtProxyUI_iOS

struct PrivacySettingsSection {
    enum Row: CaseIterable {
        case sitePermissions
        case httpsOnlyMode
        case dnsOverHTTPS
        case trackingProtection
    }
    
    var rowCount: Int {
        return Row.allCases.count
    }
    
    func cell(at index: Int) -> UITableViewCell {
        guard Row.allCases.indices.contains(index) else {
            return UITableViewCell()
        }
        
        switch Row.allCases[index] {
        case .sitePermissions:
            return SettingsViewUtils.disclosureCell(title: NSLocalizedString("Website Permissions", comment: ""))
        case .httpsOnlyMode:
            return SettingsViewUtils.disclosureCell(title: NSLocalizedString("HTTPS-Only Mode", tableName: "SettingsLocalizable", comment: ""))
        case .dnsOverHTTPS:
            return SettingsViewUtils.disclosureCell(title: L10n.bridgeConfiguration)
        case .trackingProtection:
            return SettingsViewUtils.disclosureCell(title: NSLocalizedString("Tracking Protection", comment: ""))
        }
    }
    
    func selectRow(at index: Int, from viewController: UIViewController & BridgesConfDelegate) {
        guard Row.allCases.indices.contains(index) else {
            return
        }
        
        switch Row.allCases[index] {
        case .sitePermissions:
            let destination = SitePermissionsViewController()
            viewController.navigationController?.pushViewController(destination, animated: true)
        case .httpsOnlyMode:
            let destination = HTTPSOnlyModePreferencesViewController()
            viewController.navigationController?.pushViewController(destination, animated: true)
        case .dnsOverHTTPS:
            let destination = BridgesConfViewController()
            destination.delegate = viewController
            viewController.present(UINavigationController(rootViewController: destination), animated: true)
        case .trackingProtection:
            let destination = TrackingProtectionPreferencesViewController()
            viewController.navigationController?.pushViewController(destination, animated: true)
        }
    }
}
