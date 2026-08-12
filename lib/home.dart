import 'package:flutter/material.dart';
import 'details.dart';
import 'models/model.dart';
import 'wedgits/homeitems.dart';

class HomeScreens extends StatelessWidget {
  HomeScreens({super.key});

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
      backgroundColor: Colors.grey.shade200,

      appBar: AppBar(
        backgroundColor: Colors.grey.shade200,

        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: CircleAvatar(
            backgroundColor: Colors.white,
            child: Icon(Icons.menu),
          ),
        ),

        leadingWidth: 50,

        actions: [
          CircleAvatar(
            backgroundColor: Colors.white,
            child: Icon(Icons.search),
          ),

          SizedBox(width: 8),

          Padding(
            padding: const EdgeInsets.all(8.0),
            child: CircleAvatar(
              backgroundColor: Colors.white,
              child: Icon(Icons.notifications_none_outlined),
            ),
          ),
        ],
      ),

      body: Padding(
        padding: const EdgeInsets.all(8.0),

        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Breaking News",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.black,
                  ),
                ),

                Text(
                  "Show More",
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: Color(0xff2C57F0),
                  ),
                ),
              ],
            ),

            Image.asset("assets/images/main.png"),

            SizedBox(height: 8),

            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  ChoiceChip(
                    label: Text("All"),
                    selected: true,
                    selectedColor: Color(0xffffa500),
                    onSelected: (value) {},
                  ),

                  SizedBox(width: 8),

                  ChoiceChip(
                    label: Text("Politic"),
                    selected: false,
                    onSelected: (value) {},
                  ),

                  SizedBox(width: 8),

                  ChoiceChip(
                    label: Text("Sport"),
                    selected: false,
                    onSelected: (value) {},
                  ),

                  SizedBox(width: 8),

                  ChoiceChip(backgroundColor: Colors.white,
                    label: Text("Education"),
                    selected: false,
                    onSelected: (value) {},
                  ),
                ],
              ),
            ),

            SizedBox(height: 15),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "News For You",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.black,
                  ),
                ),

                Text(
                  "Show More",
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: Color(0xff2C57F0),
                  ),
                ),
              ],
            ),

            Expanded(
              child: ListView.builder(
                itemCount: data.length,

                itemBuilder: (context, index) {
                  return GestureDetector(
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (context) =>
                              detailsScreen(news: data[index]),
                        ),
                      );
                    },

                    child: homeItems(news: data[index]),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
