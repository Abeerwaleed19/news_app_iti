import 'package:flutter/material.dart';

import 'search.dart';

class searchAction extends StatelessWidget {
  searchAction({super.key});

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
          "Search",
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: Color(0xff231F20),
          ),
        ),

        centerTitle: true,
      ),

      body: Padding(
        padding: const EdgeInsets.all(8.0),

        child: Row(
          children: [
            Expanded(
              child: TextFormField(
                onFieldSubmitted: (value) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => Searchscreen()),
                  );
                },

                decoration: InputDecoration(
                  filled: true,
                  fillColor: Color(0xffF3F3F3),
                  prefixIcon: Icon(
                    Icons.search,
                    color: Color(0xff8A8184),
                    size: 20,
                  ),

                  suffixIcon: IconButton(
                    onPressed: () {},
                    icon: Icon(Icons.close, color: Color(0xff8A8184), size: 18),
                  ),

                  hintText: "Search",

                  hintStyle: TextStyle(
                    fontWeight: FontWeight.w400,
                    fontSize: 16,
                    color: Color(0xff8A8184),
                  ),

                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Color(0xff001F3F)),
                    borderRadius: BorderRadius.circular(8),
                  ),

                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Color(0xff001F3F)),
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
            ),

            SizedBox(width: 5),

            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text(
                "Cancel",
                style: TextStyle(fontSize: 14, color: Color(0xff2C57F0)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
