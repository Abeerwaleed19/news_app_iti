import 'package:flutter/material.dart';

import 'models/model.dart';

class detailsScreen extends StatelessWidget {
  const detailsScreen({super.key, required this.news});
  final NewsModel news;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade200,
      appBar: AppBar(
        leadingWidth: 50,

        backgroundColor: Colors.grey.shade200,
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
          "News Detail",
          style: TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 14,
            color: Colors.black,
          ),
        ),
        centerTitle: true,
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: CircleAvatar(
              backgroundColor: Colors.white,
              child: Icon(Icons.bookmark_border_outlined),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.asset(
                  news.image,
                  width: double.infinity,
                  fit: BoxFit.contain,
                ),
              ),
              SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Text(
                      news.author,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: Colors.black,
                      ),
                    ),
                  ),

                  Row(
                    children: [
                      Icon(Icons.favorite_border),
                      SizedBox(width: 2),
                      Text('204'),
                    ],
                  ),
                ],
              ),
              SizedBox(height: 7),
              Text(
                "8 min read.Updated: ${news.date}",
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: Colors.black,
                ),
              ),
              SizedBox(height: 7),
              Text(
                news.content,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: Colors.black,
                ),
              ),
              SizedBox(height: 40),
              Text(
                "Xiaomi India has denied exiting the offline market for smart TV sales.The rebuttal comes in response to a claim made by  Super Plastronics Pvt Ltd chief executive officer, Avneet Singh Marwah,  that Xiaomi had closed its offline televisionsales last year,  apparently because it had ceased to serve as a viable business option",
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w500,
                  color: Color(0xff322933),
                ),
              ),
              SizedBox(height: 15),
              Text(
                "In a statement shared with FE over email, a company spokesperson said  that, “Xiaomi has a strong retail presence across multiple offline  channels besides Mi stores and Mi Homes including multi-brand stores, Mi  Preferred Partners as well as large format stores like Reliance,  Vijay Sales, Poorvika, Sangeetha, etc,” adding that brick-and-mortar  channels have been contributing to 50 percent of its smart TV sales in  the country",
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w500,
                  color: Color(0xff322933),
                ),
              ),
              SizedBox(height: 15),
              Text(
                "Underscoring the importance of offline to showcase “the superior quality  of Xiaomi smart TVs, and compare it with other marginal, fragmented  players,” the spokesperson reiterated that Xiaomi will continue to  strengthen its offline business across all categories, smart TVs  included, giving the best experience and choices across channels to its  customers.",
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w500,
                  color: Color(0xff322933),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
