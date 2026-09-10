import 'package:flutter/material.dart';
import 'language_provider.dart';
import 'worker_strings.dart';

/// Convenience extension so any widget can call:
///   final s = context.workerStrings;    // current strings (no rebuild)
///   context.watchWorkerStrings           // N/A — use ListenableBuilder instead
///
/// For reactive rebuilds, wrap with ListenableBuilder(listenable: languageProvider, ...)
extension WorkerStringsContext on BuildContext {
  /// Returns the current WorkerStrings. Does NOT cause rebuild on language change.
  WorkerStrings get workerStrings => languageProvider.strings;
}
