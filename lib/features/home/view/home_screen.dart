import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../core/widgets/skeleton_item.dart';
import '../../../core/widgets/custom_text.dart';
import '../../../core/widgets/empty_view.dart';
import '../controller/home_controller.dart';

import '../../../core/utils/settings_util.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final HomeController controller = Get.find<HomeController>();
    return Scaffold(
      appBar: AppBar(
        title: Text('home_title'.tr),
        centerTitle: true,
        actions: [
          Obx(() => DropdownButton<String>(
            value: SettingsUtil.currentTheme.value,
            icon: const Icon(Icons.brightness_6, color: Colors.white),
            dropdownColor: Theme.of(context).primaryColor,
            underline: const SizedBox(),
            items: const [
              DropdownMenuItem(
                value: 'system',
                child: Text('Auto', style: TextStyle(color: Colors.white)),
              ),
              DropdownMenuItem(
                value: 'light',
                child: Text('Light', style: TextStyle(color: Colors.white)),
              ),
              DropdownMenuItem(
                value: 'dark',
                child: Text('Dark', style: TextStyle(color: Colors.white)),
              ),
            ],
            onChanged: (String? theme) {
              if (theme != null) {
                SettingsUtil.changeTheme(theme);
              }
            },
          )),
          SizedBox(width: 8.w),
          Obx(() => DropdownButton<String>(
            value: SettingsUtil.currentLanguage.value,
            icon: const Icon(Icons.language, color: Colors.white),
            dropdownColor: Theme.of(context).primaryColor,
            underline: const SizedBox(),
            items: const [
              DropdownMenuItem(
                value: 'en',
                child: Text('EN', style: TextStyle(color: Colors.white)),
              ),
              DropdownMenuItem(
                value: 'ar',
                child: Text('AR', style: TextStyle(color: Colors.white)),
              ),
              DropdownMenuItem(
                value: 'bn',
                child: Text('BN', style: TextStyle(color: Colors.white)),
              ),
            ],
            onChanged: (String? lang) {
              if (lang != null) {
                SettingsUtil.changeLanguage(lang);
              }
            },
          )),
          SizedBox(width: 16.w),
        ],
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const SkeletonListView(itemCount: 8);
        }

        if (controller.errorMsg.isNotEmpty && controller.posts.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CustomText(
                  text: controller.errorMsg.value,
                  color: Colors.red,
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 16.h),
                ElevatedButton(
                  onPressed: controller.refreshData,
                  child: Text('retry'.tr),
                ),
              ],
            ),
          );
        }

        if (controller.posts.isEmpty) {
          return const EmptyView(message: 'No posts available.');
        }

        return RefreshIndicator(
          onRefresh: controller.refreshData,
          child: ListView.separated(
            controller: controller.scrollController,
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
            itemCount:
                controller.posts.length +
                (controller.isMoreLoading.value ? 1 : 0),
            separatorBuilder: (context, index) => SizedBox(height: 12.h),
            itemBuilder: (context, index) {
              if (index >= controller.posts.length) {
                return Padding(
                  padding: EdgeInsets.symmetric(vertical: 0.h),
                  child: const SkeletonItem(),
                );
              }

              final item = controller.posts[index];
              return Card(
                elevation: 2,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: Padding(
                  padding: EdgeInsets.all(16.r),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          CircleAvatar(
                            backgroundColor: Theme.of(context).primaryColor,
                            child: CustomText(
                              text: "${item.id}",
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(width: 12.w),
                          Expanded(
                            child: CustomText(
                              text: item.title ?? 'No Title',
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 12.h),
                      CustomText(
                        text: item.body ?? 'No Description',
                        color: Colors.grey.shade600,
                        fontSize: 14,
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        );
      }),
    );
  }
}
