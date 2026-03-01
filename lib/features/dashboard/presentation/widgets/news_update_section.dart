import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:swd_test_app/core/utils/screen_utils.dart';

class NewsUpdateSection extends StatelessWidget {
  final List<NewsItem> newsItems;
  final VoidCallback? onViewAll;

  const NewsUpdateSection({
    Key? key,
    required this.newsItems,
    this.onViewAll,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'News & Update',
              style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
            GestureDetector(
              onTap: onViewAll,
              child: Text(
                'View all',
                style: TextStyle(
                  fontSize: 15.sp,
                  fontWeight: FontWeight.w500,
                  color: const Color(0xFFEF5858),
                ),
              ),
            ),
          ],
        ),

        SizedBox(height: 16.h),

        SizedBox(
          height: 140.h,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: newsItems.length,
            itemBuilder: (context, index) {
              return NewsCard(
                newsItem: newsItems[index],
                isLast: index == newsItems.length - 1,
              );
            },
          ),
        ),
      ],
    );
  }
}

class NewsItem {
  final String imageUrl;
  final String? title;
  final String? description;
  final VoidCallback? onTap;

  NewsItem({
    required this.imageUrl,
    this.title,
    this.description,
    this.onTap,
  });
}

class NewsCard extends StatelessWidget {
  final NewsItem newsItem;
  final bool isLast;

  const NewsCard({
    Key? key,
    required this.newsItem,
    this.isLast = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: newsItem.onTap,
      child: Container(
        width: fullWidth(context) *  .7,
        margin: EdgeInsets.only(right: isLast ? 0 : 12.w),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20.r),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(17.r),
          child: Image.network(
            newsItem.imageUrl,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return Container(
                color: const Color(0xFF2A2A2A),
                child: Center(
                  child: Icon(
                    Icons.image_not_supported,
                    color: Colors.white54,
                    size: 48.sp,
                  ),
                ),
              );
            },
            loadingBuilder: (context, child, loadingProgress) {
              if (loadingProgress == null) return child;
              return Container(
                color: const Color(0xFF2A2A2A),
                child: const Center(
                  child: CircularProgressIndicator(
                    color: Color(0xFFEF5858),
                    strokeWidth: 2.5,
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}