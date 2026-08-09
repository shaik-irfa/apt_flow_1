import 'package:hive_flutter/hive_flutter.dart';

/// Reusable service for managing local data persistence with Hive.
abstract final class HiveService {
  /// Initializes Hive for Flutter applications.
  /// Must be called before `runApp()`.
  static Future<void> init() async {
    await Hive.initFlutter();
    _registerAdapters();
  }

  /// Prepared method for registering custom Hive type adapters in future features.
  static void _registerAdapters() {
    // Register custom Hive adapters here in future milestones
    // Example: Hive.registerAdapter(UserModelAdapter());
  }

  /// Reusable helper method to open a Hive box safely.
  static Future<Box<T>> openBox<T>(String boxName) async {
    if (Hive.isBoxOpen(boxName)) {
      return Hive.box<T>(boxName);
    }
    return await Hive.openBox<T>(boxName);
  }

  /// Reusable helper method to close a Hive box safely.
  static Future<void> closeBox<T>(String boxName) async {
    if (Hive.isBoxOpen(boxName)) {
      await Hive.box<T>(boxName).close();
    }
  }

  /// Reusable helper method to clear a Hive box safely.
  static Future<void> clearBox<T>(String boxName) async {
    final Box<T> box = await openBox<T>(boxName);
    await box.clear();
  }

  /// Closes all open Hive boxes.
  static Future<void> closeAll() async {
    await Hive.close();
  }
}
