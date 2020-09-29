import UIKit
import Flutter

@UIApplicationMain
@objc class AppDelegate: FlutterAppDelegate {
    
    let urlOpenEventChannelName = "com.widgetworkshop.ppp/openUrlEvents"
    let urlOpenStreamHandler = UrlOpenEventStreamHandler()
    
    
    override func application(
        _ application: UIApplication,
        didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
    ) -> Bool {
        GeneratedPluginRegistrant.register(with: self)
        
        let controller : FlutterViewController = window?.rootViewController as! FlutterViewController
        
        let urlOpenEventChannel = FlutterEventChannel(name: urlOpenEventChannelName, binaryMessenger: controller.binaryMessenger)
        
        urlOpenEventChannel.setStreamHandler(urlOpenStreamHandler)
        
        return super.application(application, didFinishLaunchingWithOptions: launchOptions)
    }
    
    override func application(
        _ app: UIApplication,
        open url: URL,
        options: [UIApplication.OpenURLOptionsKey : Any] = [:]
    ) -> Bool {
        //print("AppDelegate, url=\n\(url)")
        
        var localUrl = FileManager.default.urls(for: .cachesDirectory, in: .userDomainMask).first!
        localUrl.appendPathComponent("import_ppp.zip")
        
        try? FileManager.default.removeItem(at: localUrl)
        
        if FileManager.default.fileExists(atPath: url.path) {
            //print("copying without any restriction...")
            try! FileManager.default.copyItem(at: url, to: localUrl)
        } else {
            if !FileManager.default.isReadableFile(atPath: url.path) {
                if url.startAccessingSecurityScopedResource() {
                    try! FileManager.default.copyItem(at: url, to: localUrl)
                    
                    url.stopAccessingSecurityScopedResource()
                }
            }
        }
        
        urlOpenStreamHandler.passAMessage(localUrl.absoluteString)
        return super.application(app, open: url, options: options)
    }
}

class UrlOpenEventStreamHandler: NSObject, FlutterStreamHandler {
    private var _eventSink: FlutterEventSink?
    
    func onListen(withArguments arguments: Any?, eventSink events: @escaping FlutterEventSink) -> FlutterError? {
        _eventSink = events
        if let message = pendingMessage {
            _eventSink?(message)
            pendingMessage = nil
        }
        return nil
    }
    
    func onCancel(withArguments arguments: Any?) -> FlutterError? {
        _eventSink = nil
        return nil
    }
    
    private var pendingMessage: String?
    
    func passAMessage(_ message: String) {
        if _eventSink == nil {
            pendingMessage = message
        } else {
            _eventSink?(message)
        }
    }
}
