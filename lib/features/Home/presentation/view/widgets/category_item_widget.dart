import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:marketi_app/core/theme/app_styles.dart';
import 'package:marketi_app/core/widgets/spacing_widgets.dart';

class CategoryItem extends StatelessWidget {
  final String imageUrl;
  final String title;

  const CategoryItem({
    Key? key,
    required this.imageUrl,
    required this.title,
  }) : super(key: key);

  bool _isValidUrl(String value) {
    return Uri.tryParse(value)?.hasAbsolutePath ?? false;
  }

  @override
  Widget build(BuildContext context) {
    final isUrl = _isValidUrl(imageUrl);

    return Container(
      width: 105, // Adjust width as needed
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 105,
            height: 96,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: const Color(0xFFD9E6FF), width: 1),
            ),
            padding: EdgeInsets.all(10.sp),
            child: isUrl
                ? Image.network(
                    imageUrl,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) =>
                        const Icon(Icons.image_not_supported, size: 40),
                  )
                : Center(
                    child: Text(
                      imageUrl, // هنا هيظهر الإيموجي
                      style: const TextStyle(fontSize: 40),
                    ),
                  ),
          ),
          HeightSpace(4),
          Text(
            title,
            style: AppStyles.black500Medium12.copyWith(fontSize: 16.sp),
            textAlign: TextAlign.center,
            maxLines: 1,
          ),
        ],
      ),
    );
  }
}
