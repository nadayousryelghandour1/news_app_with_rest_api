import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:news_app/core/resources/app_color.dart';
import 'package:news_app/core/resources/app_image.dart';
import 'package:news_app/feature/details/details.dart';
import 'package:news_app/feature/home/home_cubit/home_cubit.dart';
import 'package:news_app/feature/model/article_mode.dart';
import 'package:news_app/feature/search/view.dart';
import 'package:news_app/feature/widget/home_bar.dart';
import 'package:news_app/feature/widget/news_item.dart';

// ignore: must_be_immutable
class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});
  bool hasColor = false;
  List<ArticleMode> news = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
          child: SvgPicture.asset(AppImage.burgerMenue),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
            child: Row(
              spacing: 31,
              children: [
                GestureDetector(
                  onTap: () async {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => SearchPage()),
                    );
                  },
                  child: SvgPicture.asset(
                    AppImage.search,
                    width: 20,
                    height: 20,
                  ),
                ),
                SvgPicture.asset(AppImage.notification, width: 20, height: 20),
              ],
            ),
          ),
        ],
        elevation: 0,
        scrolledUnderElevation: 0,
        forceMaterialTransparency: true,
      ),
      body: BlocBuilder<HomeCubit, HomeState>(
        builder: (context, state) {
          // ignore: avoid_print
          print(
            "========================================$state=========================================",
          );

          if (state is HomeFailure) {
            return Center(
              child: Text(
                state.msg,
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
            );
          } else if (state is HomeSuccess) {
            news = state.articles;
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Breaking News",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        "See More",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          color: AppColor.secondaryColor,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 5),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => Details(model: news[0]),
                        ),
                      );
                    },
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(15),
                      child: Image.network(
                        news[0].urlToImage ??
                            'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQATVw9KUU2-gePmreEfOPr1S4g4fOKKPlwBA&s',
                      ),
                    ),
                  ),
                  HomeBar(),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "News For You",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        "See More",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          color: AppColor.secondaryColor,
                        ),
                      ),
                    ],
                  ),

                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      child: ListView.builder(
                        itemCount: news.length - 1,
                        itemBuilder: (context, int index) {
                          return GestureDetector(
                            onTap: () {
                              Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (context) =>
                                      Details(model: news[index + 1]),
                                ),
                              );
                            },
                            child: NewsItem(
                              image:
                                  news[index + 1].urlToImage ??
                                  'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQATVw9KUU2-gePmreEfOPr1S4g4fOKKPlwBA&s',
                              title: news[index + 1].title ?? 'No Title',
                              author: news[index + 1].author ?? "No Author",
                              date:
                                  news[index + 1].publishedAt ??
                                  "No info about date",
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                ],
              ),
            );
          } else {
            return Center(
              child: CircularProgressIndicator(color: Colors.blueAccent),
            );
          }
        },
      ),
    );
  }
}
