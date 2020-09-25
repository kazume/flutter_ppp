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
        //TODO: copy with [accessSecurityScopedRessource] to make sure it works iOS 13+ outisde of Simulator
        urlOpenStreamHandler.passAMessage(url.absoluteString)
        return super.application(app, open: url, options: options)
    }
}

class UrlOpenEventStreamHandler: NSObject, FlutterStreamHandler {
    private var _eventSink: FlutterEventSink?
    
    func onListen(withArguments arguments: Any?, eventSink events: @escaping FlutterEventSink) -> FlutterError? {
        _eventSink = events
        return nil
    }
    
    func onCancel(withArguments arguments: Any?) -> FlutterError? {
        _eventSink = nil
        return nil
    }
    
    func passAMessage(_ message: String) {
        _eventSink?(message)
    }
}
