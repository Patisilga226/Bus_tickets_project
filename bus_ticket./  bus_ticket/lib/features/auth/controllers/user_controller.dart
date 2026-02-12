import 'package:get/get.dart';
import 'package:hive/hive.dart';

class AuthController extends GetxController {
  late Box _box;

  final RxBool _isFirstTime = true.obs;
  final RxBool _isLoggedIn = false.obs;

  bool get isFirstTime => _isFirstTime.value;
  bool get isLoggedIn => _isLoggedIn.value;

  @override
  void onInit() {
    super.onInit();
    _initHive();
  }

  Future<void> _initHive() async {
    _box = Hive.box('authBox');
    _loadInitialState();
  }

  void _loadInitialState() {
    _isFirstTime.value = _box.get('isFirstTime', defaultValue: true);
    _isLoggedIn.value = _box.get('isLoggedIn', defaultValue: false);
  }

  // Simuler un nouvel utilisateur
  void resetApp() async {
    await _box.clear();
    _isFirstTime.value = true;
    _isLoggedIn.value = false;

    Get.offAllNamed('/');
  }

  void setFirstTimeDone() {
    _isFirstTime.value = false;
    _box.put('isFirstTime', false);
  }

  void login() {
    _isLoggedIn.value = true;
    _box.put('isLoggedIn', true);
  }

  void logout() {
    _isLoggedIn.value = false;
    _box.put('isLoggedIn', false);
  }
}
