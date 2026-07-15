import 'package:flutter/services.dart';

/// Presents the native iOS print dialog for a local file.
///
/// This exists because `printing`'s `Printing.layoutPdf` hands iOS a callback
/// that iOS must call back into Dart to satisfy. Under FlutterFlow on iOS that
/// round trip fails and the print preview spins forever.
///
/// This plugin instead hands iOS a **file URL** and lets iOS do all the work —
/// exactly what the Files app does, which is why printing from Files works.
class LittleLinesPrint {
  static const MethodChannel _channel = MethodChannel('little_lines_print');

  /// Shows the iOS print sheet (printer picker + preview + Print) for the file
  /// at [filePath].
  ///
  /// Returns `true` if the user sent a job to a printer, `false` if they
  /// cancelled. Throws a [PlatformException] if iOS cannot render the file.
  ///
  /// [jobName] appears in the iOS print queue. Defaults to the file name.
  static Future<bool> printFile(String filePath, {String? jobName}) async {
    final completed = await _channel.invokeMethod<bool>('printFile', {
      'filePath': filePath,
      'jobName': jobName,
    });
    return completed ?? false;
  }
}
