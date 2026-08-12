import 'package:flutter/material.dart';

import 'models/model.dart';
import 'wedgits/searchitems.dart';

class Searchscreen extends StatelessWidget {
  Searchscreen({super.key});

  List<NewsModel> data = [
    NewsModel(
      image: "assets/images/1.png",
      author: "author1",
      content: "Chhattisgarh Polls: Ex Cong MLA Blames TS Deo For Losing Power",
      date: "June 13,2024",
    ),

    NewsModel(
      image: "assets/images/2.jpg",
      author: "author2",
      content: "Chhattisgarh Polls: Ex Cong MLA Blames TS Deo For Losing Power",
      date: "June 12,2024",
    ),

    NewsModel(
      image: "assets/images/3.png",
      author: "author3",
      content:
          "CM Announcement: Rajasthan BJP Chief on Delay in Govt Formation",
      date: "June 11,2024",
    ),

    NewsModel(
      image: "assets/images/4.png",
      author: "author4",
      content:
          "CM Announcement LIVE: BJP Legislative Party Meeting for Chhattisgarh Tomorrow",
      date: "June 10,2024",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor: Colors.white,

        leading: GestureDetector(
          onTap: () {
            Navigator.pop(context);
          },
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: CircleAvatar(
              backgroundColor: Colors.white,
              child: Icon(Icons.arrow_back_ios_new),
            ),
          ),
        ),

        title: Text(
          "Search results",
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: Color(0xff231F20),
          ),
        ),

        centerTitle: true,
      ),

      body: ListView.builder(
        itemCount: data.length,
        itemBuilder: (context, index) {
          return searchitems(news: data[index]);
        },
      ),
    );
  }
}
