import 'package:bible_app/views/controllers/auth_controller.dart';
import 'package:bible_app/views/controllers/loading_controller.dart';
import 'package:bible_app/views/controllers/parent_search_controller.dart';
import 'package:bible_app/views/controllers/student_profile_controller.dart';
import 'package:get/get.dart';

class ControllersBinder extends Bindings {
  @override
  void dependencies() {
    Get.put(AuthController(), permanent: true);
    Get.put(LoadingController(), permanent: true);
    Get.put(ParentSearchController(), permanent: true);
    Get.put(StudentProfileController(), permanent: true);
  }
}
