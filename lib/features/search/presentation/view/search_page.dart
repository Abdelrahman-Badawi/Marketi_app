import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:marketi_app/core/theme/app_colors.dart';
import 'package:marketi_app/core/theme/app_styles.dart';
import 'package:marketi_app/core/widgets/custome_back_icon_button_widget.dart';
import 'package:marketi_app/core/widgets/search_widget.dart';
import 'package:marketi_app/core/widgets/spacing_widgets.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  bool showPopular = false; // للتحكم في إظهار/إخفاء القائمة
  final TextEditingController searchController = TextEditingController();

  final List<String> popularItems = [
    "Pampers",
    "Toothpaste",
    "iPhone",
    "pants",
    "Laptop",
    "Fried Chicken",
    "Sugar",
    "Smart TV",
    "Xbox",
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Padding(
          padding: EdgeInsets.only(left: 14.sp, right: 14.sp, top: 14.sp),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Top Row
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CustomeBackIconButtonWidget(
                    onTap: () {
                      GoRouter.of(context).pop();
                    },
                  ),
                  Container(
                    padding: EdgeInsets.all(1.sp),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: AppColors.primaryColor,
                        width: 1.sp,
                      ),
                    ),
                    child: const Icon(
                      Icons.person,
                      size: 40,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
              HeightSpace(14),

              // Search bar
              SearchWidget(controller: searchController),

              HeightSpace(14),

              // Popular Search Toggle
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Popular Search', style: AppStyles.titleOnBordingScreen),
                  IconButton(
                    onPressed: () {
                      setState(() {
                        showPopular = !showPopular; // إظهار/إخفاء
                      });
                    },
                    icon: Icon(
                      showPopular
                          ? Icons.keyboard_arrow_up
                          : Icons.keyboard_arrow_down,
                    ),
                  ),
                ],
              ),

              // Popular Items
              if (showPopular)
                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: popularItems.map((item) {
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          searchController.text = item; // يتكتب في السيرش
                        });
                      },
                      child: Chip(
                        backgroundColor: Color(0xffD9E6FF),
                        label: Text(item),
                      ),
                    );
                  }).toList(),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
