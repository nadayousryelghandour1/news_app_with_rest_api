import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/core/resources/app_color.dart';
import 'package:news_app/feature/home/home_cubit/home_cubit.dart';
import 'package:news_app/feature/search_result/view.dart';

class SearchPage extends StatelessWidget {
  const SearchPage({super.key});

  @override
  Widget build(BuildContext context) {
    TextEditingController search = TextEditingController();
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 10),
            child: Row(
              spacing: 10,
              children: [
                SizedBox(
                  height: 60,
                  width: 309,
                  child: TextField(
                    controller: search,
                    cursorColor: AppColor.searchFieldIconsColor,
                    style: TextStyle(fontSize: 18),
                    decoration: InputDecoration(
                      hint: Text(
                        "Search...",
                        style: TextStyle(
                          fontSize: 18,
                          color: AppColor.searchFieldIconsColor,
                        ),
                      ),
                      suffixIcon: IconButton(
                        onPressed: () {
                          search.clear();
                        },
                        icon: Icon(Icons.cancel),
                      ),
                      suffixIconColor: AppColor.searchFieldIconsColor,
                      prefixIcon: IconButton(
                        onPressed: () {
                          if (search.text == '') {
                            return;
                          }
                          BlocProvider.of<HomeCubit>(
                            context,
                          ).getSearchResuts(search.text);
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (context) => SearchResult(),
                            ),
                          );
                        },
                        icon: Icon(Icons.search),
                      ),
                      prefixIconColor: AppColor.searchFieldIconsColor,
                      fillColor: AppColor.searchFieldColor,
                      filled: true,
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                          width: 1,
                          color: Colors.transparent,
                        ),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                          width: 1,
                          color: Colors.transparent,
                        ),
                      ),
                    ),
                    onSubmitted: (value) {
                      if (search.text == '') {
                        return;
                      }
                      BlocProvider.of<HomeCubit>(
                        context,
                      ).getSearchResuts(search.text);
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (context) =>
                              SearchResult(),
                        ),
                      );
                    },
                  ),
                ),
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: Text(
                      "Cancel",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: Color(0xff0E0AB1),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
