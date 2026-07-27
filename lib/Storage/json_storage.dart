import 'dart:convert';
import 'dart:io';

class JsonStorage {
  final String path;

  JsonStorage(this.path);

  Future<List<dynamic>> read() async {
    final file = File(path);

    if (!await file.exists()) {
      await file.writeAsString("[]");
    }

    final json = await file.readAsString();

    return jsonDecode(json);
  }

  Future<void> write(List<Map<String, dynamic>> data) async {
    final file = File(path);

    await file.writeAsString(JsonEncoder.withIndent("  ").convert(data));
  }
}
