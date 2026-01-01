import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/core/resources/app_color.dart';
import 'package:news_app/feature/home/home_cubit/home_cubit.dart';
import 'package:news_app/feature/search_result/view.dart';

// ignore: must_be_immutable
class HomeBar extends StatefulWidget {
  HomeBar({super.key});

  @override
  State<HomeBar> createState() => _HomeBarState();
}

class _HomeBarState extends State<HomeBar> {
  int indexActive = 0;
  List<String> choices = ["travel", "Technology", "Business", "Entertainment"];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 14),
      child: SizedBox(
        height: 40,
        child: ListView.builder(
          itemCount: choices.length,
          scrollDirection: Axis.horizontal,
          itemBuilder: (context, int index) {
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 5),
              child: ElevatedButton(
                onPressed: () {
                  setState(() {
                    indexActive = index;
                  });
                  BlocProvider.of<HomeCubit>(context).getSearchResuts(choices[index]);
                    
                  Navigator.of(
                    context,
                  ).push(MaterialPageRoute(builder: (context) => SearchResult()));
                },
                style: ElevatedButton.styleFrom(
                  side: BorderSide(
                    width: 1,
                    color: indexActive == index ? Colors.transparent : Colors.black,
                  ),
                  backgroundColor: indexActive == index ? AppColor.choiceColor : Colors.white,
                ),
                child: Text(
                  choices[index],
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w400,
                    color: AppColor.primaryColor,
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
