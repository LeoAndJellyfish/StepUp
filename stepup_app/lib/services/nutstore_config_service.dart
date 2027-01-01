import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// 坚果云配置服务
/// 管理坚果云 WebDAV 的连接配置；密码使用系统级安全存储（Windows DPAPI / Android Keystore）
class NutstoreConfigService {
  static const String _keyServerUrl = 'nutstore_server_url';
  static const String _keyUsername = 'nutstore_username';
  static const String _keyPassword = 'nutstore_password';
  static const String _keyPasswordIv = 'nutstore_password_iv';
  static const String _keyEnabled = 'nutstore_enabled';
  static const String _keyLastBackupTime = 'nutstore_last_backup_time';
  static const String _keyAutoBackup = 'nutstore_auto_backup';

  static const FlutterSecureStorage _secureStorage = FlutterSecureStorage();
  SharedPreferences? _prefs;

  Future<SharedPreferences> get _preferences async {
    _prefs ??= await SharedPreferences.getInstance();
    return _prefs!;
  }

  /// 获取默认服务器地址（坚果云 WebDAV）
  String getDefaultServerUrl() {
    return 'https://dav.jianguoyun.com/dav/';
  }

  /// 保存服务器地址
  Future<void> setServerUrl(String url) async {
    final prefs = await _preferences;
    await prefs.setString(_keyServerUrl, url);
  }

  /// 获取服务器地址
  Future<String?> getServerUrl() async {
    final prefs = await _preferences;
    return prefs.getString(_keyServerUrl) ?? getDefaultServerUrl();
  }

  /// 保存用户名
  Future<void> setUsername(String username) async {
    final prefs = await _preferences;
    await prefs.setString(_keyUsername, username);
  }

  /// 获取用户名
  Future<String?> getUsername() async {
    final prefs = await _preferences;
    return prefs.getString(_keyUsername);
  }

  /// 保存密码（写入系统级安全存储，并清理旧版 SharedPreferences 条目）
  Future<void> setPassword(String password) async {
    final prefs = await _preferences;
    await prefs.remove(_keyPassword);
    await prefs.remove(_keyPasswordIv);
    if (password.isEmpty) {
      await _secureStorage.delete(key: _keyPassword);
    } else {
      await _secureStorage.write(key: _keyPassword, value: password);
    }
  }

  /// 获取密码（从系统级安全存储读取，并清理旧版固定密钥加密遗留字段）
  Future<String?> getPassword() async {
    try {
      final value = await _secureStorage.read(key: _keyPassword);
      if (value != null && value.isNotEmpty) {
        return value;
      }
    } catch (_) {
      return null;
    }

    try {
      final prefs = await _preferences;
      if (prefs.containsKey(_keyPassword) || prefs.containsKey(_keyPasswordIv)) {
        await prefs.remove(_keyPassword);
        await prefs.remove(_keyPasswordIv);
      }
    } catch (_) {}

    return null;
  }

  /// 设置是否启用坚果云备份
  Future<void> setEnabled(bool enabled) async {
    final prefs = await _preferences;
    await prefs.setBool(_keyEnabled, enabled);
  }

  /// 获取是否启用坚果云备份
  Future<bool> isEnabled() async {
    final prefs = await _preferences;
    return prefs.getBool(_keyEnabled) ?? false;
  }

  /// 设置是否自动备份
  Future<void> setAutoBackup(bool autoBackup) async {
    final prefs = await _preferences;
    await prefs.setBool(_keyAutoBackup, autoBackup);
  }

  /// 获取是否自动备份
  Future<bool> isAutoBackup() async {
    final prefs = await _preferences;
    return prefs.getBool(_keyAutoBackup) ?? false;
  }

  /// 保存最后备份时间
  Future<void> setLastBackupTime(DateTime time) async {
    final prefs = await _preferences;
    await prefs.setInt(_keyLastBackupTime, time.millisecondsSinceEpoch);
  }

  /// 获取最后备份时间
  Future<DateTime?> getLastBackupTime() async {
    final prefs = await _preferences;
    final timestamp = prefs.getInt(_keyLastBackupTime);
    if (timestamp == null) return null;
    return DateTime.fromMillisecondsSinceEpoch(timestamp);
  }

  /// 检查配置是否完整
  Future<bool> isConfigured() async {
    final username = await getUsername();
    final password = await getPassword();
    return username != null &&
        username.isNotEmpty &&
        password != null &&
        password.isNotEmpty;
  }

  /// 清除所有配置
  Future<void> clearConfig() async {
    try {
      await _secureStorage.delete(key: _keyPassword);
    } catch (_) {}
    final prefs = await _preferences;
    await prefs.remove(_keyServerUrl);
    await prefs.remove(_keyUsername);
    await prefs.remove(_keyPassword);
    await prefs.remove(_keyPasswordIv);
    await prefs.remove(_keyEnabled);
    await prefs.remove(_keyLastBackupTime);
    await prefs.remove(_keyAutoBackup);
  }

  /// 获取配置信息（不包含密码）
  Future<Map<String, dynamic>> getConfigInfo() async {
    return {
      'serverUrl': await getServerUrl(),
      'username': await getUsername(),
      'enabled': await isEnabled(),
      'autoBackup': await isAutoBackup(),
      'lastBackupTime': (await getLastBackupTime())?.toIso8601String(),
      'isConfigured': await isConfigured(),
    };
  }
}
