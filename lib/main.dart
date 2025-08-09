import 'package:flutter/material.dart'; 

void main() 
{
  runApp(MyApp()); // start the app
}

class MyApp extends StatelessWidget 
{
  @override
  Widget build(BuildContext context) 
  {
    return MaterialApp(
      debugShowCheckedModeBanner: false, // hide debug banner
      home: Scaffold(
        appBar: AppBar(
          title: Text(
            "Column and Row Layout", // app title text
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 20, // title font size
              color: Colors.white, // title text color
            ),
          ),
          centerTitle: true, // center the title
          backgroundColor: const Color.fromARGB(255, 70, 95, 107), // appbar color
        ),
        body: Column(
          mainAxisAlignment: MainAxisAlignment.center, // center vertically
          children: [
            // first row with 3 colored boxes
            Row(
              mainAxisAlignment: MainAxisAlignment.center, // center horizontally
              children: [
                buildBox(Colors.red, "1"),   // red box with text 1
                buildBox(Colors.green, "2"), // green box with text 2
                buildBox(Colors.blue, "3"),  // blue box with text 3
              ],
            ),
            SizedBox(height: 40), // vertical space between rows

            // large orange container with centered text
            Container(
              height: 100, // container height
              width: 300,  // container width
              color: Colors.orange, // container color
              alignment: Alignment.center, // center child text
              child: Text(
                "Large Container",
                style: TextStyle(
                  color: Colors.white, // text color
                  fontWeight: FontWeight.bold,
                  fontSize: 22, // text size
                ),
              ),
            ),
            SizedBox(height: 40), // space before bottom row

            // bottom row with two colored buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.center, // center horizontally
              children: [
                buildSmallBox(Colors.purple, "Left"),  // purple button with left text
                buildSmallBox(Colors.teal, "Right"),   // teal button with right text
              ],
            ),
          ],
        ),
      ),
    );
  }

  // create a square colored box with text inside
  Widget buildBox(Color color, String text) 
  {
    return Container(
      height: 80, // box height
      width: 80,  // box width
      color: color, // box color
      margin: EdgeInsets.all(10), // margin around box
      alignment: Alignment.center, // center text
      child: Text(
        text,
        style: TextStyle(
          color: Colors.white, // text color
          fontWeight: FontWeight.bold,
          fontSize: 24, // text size
        ),
      ),
    );
  }

  // create a smaller colored box like a button with text
  Widget buildSmallBox(Color color, String text) 
  {
    return Container(
      height: 50, // box height
      width: 100, // box width
      color: color, // box color
      margin: EdgeInsets.all(10), // margin around box
      alignment: Alignment.center, // center text
      child: Text(
        text,
        style: TextStyle(
          color: Colors.white, // text color
          fontWeight: FontWeight.bold,
          fontSize: 18, // text size
        ),
      ),
    );
  }
}