import 'package:hive_flutter/hive_flutter.dart';
import 'package:path_provider/path_provider.dart';


class StorageService {
static const String tasksBox = 'tasksBox';


static Future<void> init() async {
// Initialize Hive
final dir = await getApplicationDocumentsDirectory();
await Hive.initFlutter(dir.path);


// register adapters here if you create them
// Hive.registerAdapter(TaskAdapter());


await Hive.openBox(tasksBox);
}
}