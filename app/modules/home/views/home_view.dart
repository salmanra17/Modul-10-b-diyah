import 'package:flutter/material.dart';
import 'package:flutter_crud_api/app/routes/app_pages.dart';
import 'package:flutter_crud_api/app/utils/app_color.dart';
import 'package:flutter_crud_api/app/widgets/no_data.dart';
import 'package:flutter_crud_api/app/widgets/no_network.dart';
import 'package:get/get.dart';
import '../controllers/home_controller.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      body: GetBuilder<HomeController>(
        // ✅ panggil loadPost di sini, aman dan tidak ganggu layout
        initState: (_) => WidgetsBinding.instance.addPostFrameCallback(
          (_) => controller.loadPost(),
        ),
        builder: (controller) {
          if (controller.isLoading) {
            return Center(child: CircularProgressIndicator());
          }
          if (controller.homeScreen) {
            return NoNetwork(onInit: () => controller.loadPost());
          }
          return ListView(
            physics: BouncingScrollPhysics(),
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 36),
            children: [
              SizedBox(height: 16),
              // Section 1 - Welcome
              Container(
                margin: EdgeInsets.only(bottom: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        ClipOval(
                          child: SizedBox(
                            width: 42,
                            height: 42,
                            child: Image.network(
                              "https://ui-avatars.com/api/?name=${controller.box.read('name')}&format=png",
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        SizedBox(width: 24),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Selamat datang kembali",
                              style: TextStyle(
                                fontSize: 12,
                                color: AppColor.secondarySoft,
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              controller.box.read('name') ?? '-',
                              style: TextStyle(fontWeight: FontWeight.w500),
                            ),
                          ],
                        ),
                      ],
                    ),
                    InkWell(
                      onTap: () => controller.logout(),
                      child: Text("Logout"),
                    ),
                  ],
                ),
              ),
              // Section 2 - Card Info
              Container(
                width: MediaQuery.of(context).size.width,
                padding: EdgeInsets.only(
                    left: 24, top: 24, right: 24, bottom: 16),
                decoration: BoxDecoration(
                  color: AppColor.primary,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      controller.box.read('email') ?? '-',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    SizedBox(height: 20),
                    Container(
                      width: MediaQuery.of(context).size.width,
                      padding: EdgeInsets.symmetric(
                          horizontal: 8, vertical: 16),
                      decoration: BoxDecoration(
                        color: AppColor.primarySoft,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Column(
                        children: [
                          Text(
                            "Jumlah Post",
                            style:
                                TextStyle(fontSize: 12, color: Colors.white),
                          ),
                          Text(
                            controller.posts?.status == 200
                                ? "${controller.posts!.items!.length}"
                                : "0",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 14),
              // Section 3 - List Post
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "List Post Terbaru",
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                  TextButton(
                    onPressed: () => Get.toNamed(Routes.ALL_POST),
                    child: Text("tampilkan semua"),
                    style: TextButton.styleFrom(
                        foregroundColor: AppColor.primary),
                  ),
                ],
              ),
              controller.posts?.status == 200
                  ? Column(
                      children: List.generate(
                        controller.posts!.items!.length,
                        (index) {
                          var postData = controller.posts!.items![index];
                          return Column(
                            children: [
                              InkWell(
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
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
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
                              ),
                              if (index > controller.posts!.items!.length - 1)
                                SizedBox(height: 16),
                            ],
                          );
                        },
                      ),
                    )
                  : NoData(),
              SizedBox(height: 64),
            ],
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Get.toNamed(Routes.ADD_POST),
        backgroundColor: AppColor.primary,
        child: Icon(Icons.add),
      ),
    );
  }
}