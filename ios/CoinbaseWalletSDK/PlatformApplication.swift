//
//  PlatformApplication.swift
//  CoinbaseWalletSDK
//
//  Created by Codex on 4/1/26.
//

import Foundation

#if canImport(UIKit)
import UIKit
#elseif canImport(AppKit)
import AppKit
#endif

public protocol PlatformApplicationProtocol {
    func canOpenURL(_ url: URL) -> Bool
    func open(_ url: URL, completionHandler: @escaping (Bool) -> Void)
}

public enum PlatformApplication {
    public static let shared: PlatformApplicationProtocol = DefaultPlatformApplication()
}

private struct DefaultPlatformApplication: PlatformApplicationProtocol {
    func canOpenURL(_ url: URL) -> Bool {
        #if canImport(UIKit)
        return UIApplication.shared.canOpenURL(url)
        #elseif canImport(AppKit)
        return NSWorkspace.shared.urlForApplication(toOpen: url) != nil
        #else
        return false
        #endif
    }
    
    func open(_ url: URL, completionHandler: @escaping (Bool) -> Void) {
        #if canImport(UIKit)
        UIApplication.shared.open(url, options: [:], completionHandler: completionHandler)
        #elseif canImport(AppKit)
        completionHandler(NSWorkspace.shared.open(url))
        #else
        completionHandler(false)
        #endif
    }
}
