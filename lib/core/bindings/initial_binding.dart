import 'package:get/get.dart';
import '../../features/dashboard/controllers/job_controller.dart';
import '../../features/profile/controllers/auth_controller.dart';

class InitialBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(AuthController(), permanent: true);
    Get.put(JobController(), permanent: true);
  }
}
