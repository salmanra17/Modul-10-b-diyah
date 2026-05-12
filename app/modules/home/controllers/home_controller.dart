import 'package:flutter_crud_api/app/data/post_model.dart';
import 'package:flutter_crud_api/app/routes/app_pages.dart';
import 'package:flutter_crud_api/app/services/post_api.dart';
import 'package:flutter_crud_api/app/widgets/custom_alert_dialog.dart';
import 'package:flutter_crud_api/app/widgets/loading.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class HomeController extends GetxController {
  PostListModel? posts;
  final box = GetStorage();
  bool homeScreen = false;
  bool isLoading = true; // ✅ tambah flag loading

  loadPost() async {
    isLoading = true;
    homeScreen = false;
    update();
    showLoading();

    try {
      posts = await PostApi().loadPostAPI();
    } catch (e) {
      print("Error loadPost: $e");
      posts = null;
    }

    stopLoading();
    isLoading = false;

    if (posts == null) {
      homeScreen = true; // anggap no network jika null
    } else if (posts!.status == 200) {
      homeScreen = false;
    } else if (posts!.status == 204) {
      homeScreen = false;
      print("Empty");
    } else if (posts!.status == 404) {
      homeScreen = true;
    } else if (posts!.status == 401) {
      homeScreen = true;
    } else {
      homeScreen = false;
      print("something wrong");
    }

    update();
  }

  logout() async {
    CustomAlertDialog.showPresenceAlert(
      title: "Logout System",
      message: "Apakah anda yakin akan logout dari sistem ?",
      onCancel: () => Get.back(),
      onConfirm: () async {
        Get.back();
        try {
          box.remove("token");
          box.remove("name");
          box.remove("email");
          update();
          await Get.offAllNamed(Routes.LOGIN);
        } catch (e) {}
      },
    );
  }
}