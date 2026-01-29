import 'package:flutter/material.dart';

void main() {
  runApp(Profile());
}

class Profile extends StatelessWidget {
  const Profile({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      home: Scaffold(
        backgroundColor: Colors.white,
        body: SingleChildScrollView(
          child: Column(
            children: [
              Stack(
                clipBehavior: Clip.none,
                alignment: AlignmentGeometry.center,
                children: [
                  Image.asset('images/Luffy_wallpaper.jpeg'),
                  Positioned(
                    top: 170,
                    child: Container(
                      height: 90,
                      width: 90,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(70),
                        border: Border.all(color: Colors.white, width: 3),
                        image: DecorationImage(
                          image: AssetImage('images/evan.jpg'),
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    top: 40,
                    left: 30,
                    child: TextButton.icon(
                      onPressed: () {
                        print('print');
                      },
                      label: Icon(
                        Icons.arrow_circle_left_sharp,
                        size: 40,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 60),
              Text(
                "Evan-XS",
                style: TextStyle(fontSize: 20, fontFamily: 'PlaypenSansArabic'),
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  elevation: 5,
                  backgroundColor: Colors.red,
                ),
                onPressed: () {
                  print('followed');
                },
                child: Text('follow', style: TextStyle(fontSize: 20)),
              ),
              Container(
                margin: EdgeInsets.all(17),
                width: double.infinity,
                height: 70,
                decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 235, 234, 232),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text('Followers', style: TextStyle(fontSize: 16)),
                        Text('3.7 k', style: TextStyle(fontSize: 16)),
                      ],
                    ),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text('Likes', style: TextStyle(fontSize: 16)),
                        Text('12.5 k', style: TextStyle(fontSize: 16)),
                      ],
                    ),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text('Favorited', style: TextStyle(fontSize: 16)),
                        Text('24x', style: TextStyle(fontSize: 16)),
                      ],
                    ),
                  ],
                ),
              ),
              Container(
                margin: EdgeInsets.fromLTRB(17, 0, 17, 0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Posts',
                      style: TextStyle(
                        fontSize: 17,
                        fontFamily: 'PlaypenSansArabic',
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        print('show');
                      },
                      child: Text(
                        'Show all',
                        style: TextStyle(
                          fontSize: 17,
                          color: const Color.fromARGB(255, 230, 17, 105),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 15),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(child: Image.asset('images/zoro.jpeg')),
                    SizedBox(width: 10),
                    Expanded(child: Image.asset('images/zenitso.jpeg')),
                  ],
                ),
              ),
              SizedBox(height: 10),
              Container(
                padding: EdgeInsetsDirectional.symmetric(horizontal: 15),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(child: Image.asset('images/tanjiro.jpeg')),
                    SizedBox(width: 10),
                    Expanded(child: Image.asset('images/solo.jpeg')),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
