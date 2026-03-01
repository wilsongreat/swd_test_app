import 'package:get_it/get_it.dart';
import 'package:swd_test_app/features/auth/presentation/controller/auth_controller.dart';

final diContainer = GetIt.instance;

Future<void> init() async {
  diContainer.registerFactory(() => AuthController());

}
