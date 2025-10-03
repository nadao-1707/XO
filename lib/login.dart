// ignore_for_file: deprecated_member_use, must_be_immutable

import 'package:flutter/material.dart';
import 'package:xo/game_ui.dart';

class Login extends StatelessWidget {
  static const String routeName="login";
  String player1name="";
  String player2name="";

  Login({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Container(
          padding: EdgeInsets.all(16),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0XFF00D2FF), Color(0XFF3A7BD5)],
              begin: FractionalOffset.topCenter,
              end: FractionalOffset.bottomCenter,
            ),
          ),
          child: Column(
            children: [
              Expanded(
                flex: 6,
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Positioned(
                      top: 0,
                      left: -70,
                      child: Text(
                        "X",
                        style: TextStyle(
                          color: Colors.black.withOpacity(0.1),
                          fontFamily: 'MadimiOne',
                          fontSize: 450,
                        ),
                      ),
                    ),
                    Positioned(
                      top: -140,
                      right: -70,
                      child: Text(
                        "O",
                        style: TextStyle(
                          color: Colors.black.withOpacity(0.1),
                          fontFamily: 'MadimiOne',
                          fontSize: 450,
                        ),
                      ),
                    ),
                    Align(
                      alignment: Alignment.center,
                      child: Text(
                        "Tik-Tac-Toe",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 60,
                          color: Colors.white,
                          fontFamily: 'MadimiOne',
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                "Pick who goes first?",
                style: TextStyle(
                  fontSize: 28,
                  color: Colors.white,
                  fontFamily: 'MadimiOne',
                ),
              ),
              Expanded(
                flex: 2,
                child: Row(
                  children: [
                    Expanded(
                      child: Container(
                        padding: EdgeInsets.all(5),
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          onPressed: () {
                            Navigator.pushNamed(context, Gameui.routeName,arguments: [player1name,player2name,true]);
                          },
                          child: FittedBox(
                            child: Text(
                              "X",
                              style: TextStyle(
                                color: Colors.red,
                                fontSize: 500,
                                fontWeight: FontWeight.bold,
                                fontFamily: 'MadimiOne',
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    Expanded(
                      child: Container(
                        padding: EdgeInsets.all(5),
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          onPressed: () {
                            Navigator.pushNamed(context, Gameui.routeName,arguments: [player1name,player2name,false]);
                          },
                          child: FittedBox(
                            child: Text(
                              "O",
                              style: TextStyle(
                                color: Colors.green,
                                fontSize: 500,
                                fontWeight: FontWeight.bold,
                                fontFamily: 'MadimiOne',
                              ),
                            ),
                          ), 
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Flexible(
                child: Row(
                  children: [
                    Expanded(
                      child: Container(
                        padding: EdgeInsets.all(5),
                        child: TextField(
                          onChanged: (value) {
                            player1name=value;
                          },
                          cursorColor: Color(0XFF3A7BD5),
                          decoration: InputDecoration(
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: BorderSide.none,
                            ),
                            filled: true,
                            fillColor: Colors.white,
                            hintText: "Player's 1 name",
                            hintStyle: TextStyle(color: Colors.grey),
                          ),
                        ),
                      ),
                    ),
                    Expanded(
                      child: Container(
                        padding: EdgeInsets.all(5),
                        child: TextField(
                          onChanged: (value) {
                            player2name=value;
                          },
                          cursorColor: Color(0XFF3A7BD5),
                          decoration: InputDecoration(
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: BorderSide.none,
                            ),
                            filled: true,
                            fillColor: Colors.white,
                            hintText: "Player's 2 name",
                            hintStyle: TextStyle(color: Colors.grey),
                          ),
                        ),
                      ),
                    ),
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
