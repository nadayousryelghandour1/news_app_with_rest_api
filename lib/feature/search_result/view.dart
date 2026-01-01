import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
// ignore: unused_import
import 'package:news_app/core/module/search_data.dart';
import 'package:news_app/feature/details/details.dart';
import 'package:news_app/feature/home/home_cubit/home_cubit.dart';
import 'package:news_app/feature/model/article_mode.dart';
import 'package:news_app/feature/widget/result_item.dart';

// ignore: must_be_immutable
class SearchResult extends StatelessWidget {
   SearchResult({super.key});
   List<ArticleMode> data = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Search Result",
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
        leading: BackButton(
          onPressed: () {
            BlocProvider.of<HomeCubit>(context).gerHeadlinesData();
            Navigator.pop(context);
          },
        ),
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
          if (state is SearchFailure) {
            return Center(child: Text(state.msg));
          }
          if (state is SearchSuccess) {
            data = state.articles;
            return ListView.builder(
              itemCount: data.length,
              itemBuilder: (context, int index) {
                return GestureDetector(
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (context) => Details(model: data[index]),
                      ),
                    );
                  },
                  child: ResultItem(
                    title: data[index].title ?? "No Title",
                    author: data[index].author ?? "No Author",
                    date: data[index].publishedAt ?? "No Date",
                    img:
                        data[index].urlToImage ??
                        "'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQATVw9KUU2-gePmreEfOPr1S4g4fOKKPlwBA&s'",
                  ),
                );
              },
            );
          }
          return Center(child: CircularProgressIndicator(color: Colors.blue));
        },
      ),
    );
  }
}
