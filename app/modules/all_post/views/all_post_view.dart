import 'package:flutter/material.dart';
import 'package:flutter_crud_api/app/routes/app_pages.dart';
import 'package:flutter_crud_api/app/utils/app_color.dart';
import 'package:flutter_crud_api/app/widgets/auto_load.dart';
import 'package:flutter_crud_api/app/widgets/no_data.dart';
import 'package:get/get.dart';
import '../controllers/all_post_controller.dart';

class AllPostView extends GetView<AllPostController> {
  const AllPostView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GetBuilder<AllPostController>(
      builder: (controller) => AutoLoad(
        onInit: () async {
          await controller.loadPost();
        },
        child: Scaffold(
          appBar: AppBar(
            title: Text(
              'Semua Data Post',
              style: TextStyle(
                color: AppColor.secondary,
                fontSize: 14,
              ),
            ),
            leading: IconButton(
              onPressed: () => Get.back(),
              icon: Icon(Icons.arrow_back, color: AppColor.secondary),
            ),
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
          body: GetBuilder<AllPostController>(
            builder: (controller) => controller.posts?.status == 200
                ? ListView.separated(
                    itemCount: controller.posts!.items!.length,
                    shrinkWrap: true,
                    physics: BouncingScrollPhysics(),
                    padding: EdgeInsets.all(16),
                    separatorBuilder: (context, index) =>
                        SizedBox(height: 16),
                    itemBuilder: (context, index) {
                      var postData = controller.posts!.items![index];
                      return InkWell(
                        onTap: () => Get.toNamed(
                          Routes.DETAIL_POST,
                          arguments: {
                            "id": "${postData.id}",
                            "title": "${postData.title}",
                            "content": "${postData.content}",
                          },
                        ),
                        borderRadius: BorderRadius.circular(8),
                        child: Container(
                          width: MediaQuery.of(context).size.width,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(
                              width: 1,
                              color: AppColor.primaryExtraSoft,
                            ),
                          ),
                          padding: EdgeInsets.all(20),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                postData.title ?? "-",
                                style: TextStyle(
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              SizedBox(height: 4),
                              Text(
                                postData.content ?? "-",
                                style: TextStyle(fontSize: 12),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  )
                : NoData(),
          ),
        ),
      ),
    );
  }
}