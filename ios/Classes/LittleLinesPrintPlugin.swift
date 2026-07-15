import Flutter
import UIKit

public class LittleLinesPrintPlugin: NSObject, FlutterPlugin {

  public static func register(with registrar: FlutterPluginRegistrar) {
    let channel = FlutterMethodChannel(
      name: "little_lines_print",
      binaryMessenger: registrar.messenger()
    )
    let instance = LittleLinesPrintPlugin()
    registrar.addMethodCallDelegate(instance, channel: channel)
  }

  public func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
    guard call.method == "printFile" else {
      result(FlutterMethodNotImplemented)
      return
    }

    guard let args = call.arguments as? [String: Any],
          let filePath = args["filePath"] as? String else {
      result(FlutterError(code: "BAD_ARGS",
                          message: "filePath is required",
                          details: nil))
      return
    }

    let url = URL(fileURLWithPath: filePath)

    guard FileManager.default.fileExists(atPath: filePath) else {
      result(FlutterError(code: "NO_FILE",
                          message: "No file at path",
                          details: filePath))
      return
    }

    guard UIPrintInteractionController.canPrint(url) else {
      result(FlutterError(code: "CANNOT_PRINT",
                          message: "iOS cannot print this file type",
                          details: filePath))
      return
    }

    // Every UIKit call must happen on the main thread. Getting this wrong is
    // precisely the bug we are working around.
    DispatchQueue.main.async {
      let controller = UIPrintInteractionController.shared

      let info = UIPrintInfo.printInfo()
      info.outputType = .general
      info.jobName = (args["jobName"] as? String) ?? url.lastPathComponent
      controller.printInfo = info

      // A file URL, not bytes. iOS memory-maps it and renders it natively.
      controller.printingItem = url

      let completion: UIPrintInteractionController.CompletionHandler = {
        (_, completed, error) in
        if let error = error {
          result(FlutterError(code: "PRINT_FAILED",
                              message: error.localizedDescription,
                              details: nil))
        } else {
          result(completed)
        }
      }

      // iPad presents the sheet as a popover and needs an anchor.
      if UIDevice.current.userInterfaceIdiom == .pad,
         let view = self.topView() {
        let anchor = CGRect(x: view.bounds.midX, y: view.bounds.midY,
                            width: 0, height: 0)
        controller.present(from: anchor, in: view, animated: true,
                           completionHandler: completion)
      } else {
        controller.present(animated: true, completionHandler: completion)
      }
    }
  }

  private func topView() -> UIView? {
    let scenes = UIApplication.shared.connectedScenes
      .compactMap { $0 as? UIWindowScene }
    let window = scenes.flatMap { $0.windows }.first { $0.isKeyWindow }
      ?? scenes.first?.windows.first
    return window?.rootViewController?.view
  }
}
