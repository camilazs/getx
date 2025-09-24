import 'package:get_storage/get_storage.dart';

class StorageService {
  final _box = GetStorage();
  T? read<T>(String key) => _box.read<T>(key);
  void write(String key, dynamic value) => _box.write(key, value);
}
