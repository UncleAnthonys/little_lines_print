# little_lines_print

Presents the native iOS print dialog (`UIPrintInteractionController`) for a
local file path.

## Why

`printing`'s `Printing.layoutPdf` gives iOS an `onLayout` callback that iOS
must call back into Dart to satisfy. Under FlutterFlow on iOS that round trip
fails: the print sheet opens, the preview spins forever, and no error surfaces.
Android is unaffected.

This plugin hands iOS a **file URL** instead and lets iOS render it natively —
the same path the Files app uses, which is why printing from Files works.

`flutter_print` does the same thing, but declares `sdk: ^3.12.0` /
`flutter: >=3.44.0`, which FlutterFlow's toolchain cannot resolve. The iOS API
used here has existed since iOS 4.2, so this package's constraints are
deliberately permissive.

## Usage

```dart
import 'package:little_lines_print/little_lines_print.dart';

final completed = await LittleLinesPrint.printFile('/path/to/file.pdf');
```

iOS only. Use `printing` on Android.
