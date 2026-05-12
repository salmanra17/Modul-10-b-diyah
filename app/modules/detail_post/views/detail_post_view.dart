import 'package:flutter/material.dart';
import 'package:flutter_crud_api/app/routes/app_pages.dart';
import 'package:flutter_crud_api/app/utils/app_color.dart';
import 'package:flutter_crud_api/app/widgets/custom_input.dart';
import 'package:get/get.dart';
import '../controllers/detail_post_controller.dart';

class DetailPostView extends GetView<DetailPostController> {
  const DetailPostView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Detail Post',
          style: TextStyle(
            color: AppColor.secondary,
            fontSize: 14,
          ),
        ),
        leading: IconButton(
          onPressed: () => Get.back(),
          icon: Icon(Icons.arrow_back, color: AppColor.secondary),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Get.toNamed(
                Routes.EDIT_POST,
                arguments: controller.argsData,
              );
            },
            child: Text('Edit'),
            style: TextButton.styleFrom(
              foregroundColor: AppColor.primary,
            ),
          ),
        ],
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        bottom: PreferredSize(
          preferredSize: Size.fromHeight(1),
          child: Container(
            width: MediaQuery.of(context).size.width,
            height: 1,
            color: AppColor.secondaryExtraSoft,
          ),
        ),
      ),
      body: ListView(
        shrinkWrap: true,
        physics: BouncingScrollPhysics(),
        padding: EdgeInsets.all(20),
        children: [
          // Judul Post (tidak bisa diedit)
          CustomInput(
            controller: controller.titleC,
            label: 'Judul Post',
            hint: 'Judul post',
            disabled: true,
          ),
          // Konten Post (tidak bisa diedit)
          CustomInput(
            controller: controller.contentC,
            label: 'Konten Post',
            hint: 'Konten post',
            disabled: true,
          ),
          SizedBox(height: 32),
          // Tombol Hapus
          ElevatedButton(
            onPressed: () {
              controller.deletePost();
            },
            child: Text(
              'Hapus Post',
              style: TextStyle(fontSize: 16),
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColor.warning,
              padding: EdgeInsets.symmetric(vertical: 18),
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
          ),
        ],
      ),
    );
  }
}