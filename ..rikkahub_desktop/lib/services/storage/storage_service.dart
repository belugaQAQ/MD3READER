abstract class StorageService {
  Future<String> getApplicationDocumentsDirectory();

  Future<String> getTemporaryDirectory();

  Future<String> getApplicationSupportDirectory();

  Future<bool> saveFile(String path, List<int> bytes);

  Future<List<int>> readFile(String path);

  Future<bool> deleteFile(String path);

  Future<bool> fileExists(String path);
}
