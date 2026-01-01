import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:news_app/core/resources/app_color.dart';

class ResultItem extends StatelessWidget {
  const ResultItem({
    super.key,
    required this.title,
    required this.author,
    required this.date,
    required this.img,
  });
  final String title;
  final String author;
  final String date;
  final String img;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 100,
      margin: EdgeInsets.symmetric(vertical: 16,horizontal: 20),
      child: Row(
        spacing: 10,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          SizedBox(
            width: 240,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                ),
                Row(
                  spacing: 5,
                  children: [
                    Text(
                      author,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                        color: AppColor.searchFieldIconsColor
                      ),
                    ),
                    Text(
                      DateFormat('dd MMM yyyy').format(DateTime.parse(date)),
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                        color: AppColor.searchFieldIconsColor
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Container(
            width: 116,
            height: 80,
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(15)),
            child: ClipRRect(
              borderRadius: BorderRadiusGeometry.circular(15),
              child: Image.network(img, fit: BoxFit.fill),
            ),
          ),
        ],
      ),
    );
  }
}
