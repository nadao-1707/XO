// ignore_for_file: must_be_immutable, non_constant_identifier_names, avoid_types_as_parameter_names, prefer_const_constructors_in_immutables

import 'package:flutter/material.dart';
import 'package:xo/login.dart';
import 'package:xo/xo_button.dart';

class Gameui extends StatefulWidget {
  static const String routeName = "gameUI";
  const Gameui({super.key});

  @override
  State<Gameui> createState() => _GameuiState();
}

class _GameuiState extends State<Gameui> {
  List<String> board = ["", "", "", "", "", "", "", "", ""];
  late bool turn; //true=X, false=O
  int counter = 0;
  int player1Score = 0;
  int player2Score = 0;
  late List<dynamic> playersNames;
  int gameCount = 0;

  @override
  Widget build(BuildContext context) {
    playersNames = ModalRoute.of(context)!.settings.arguments as List<dynamic>;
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
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pushReplacementNamed(
                          context,
                          Login.routeName,
                        );
                      },
                      child: Text("Back", style: TextStyle(fontSize: 20)),
                    ),
                  ),
                  Spacer(),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        resetAll();
                      },
                      child: Text("Reset", style: TextStyle(fontSize: 20)),
                    ),
                  ),
                ],
              ),

              Expanded(
                flex: 3,
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 20),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: Container(
                      color: Colors.white,
                      child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  playersNames[0] == ""
                                      ? "player1"
                                      : playersNames[0],
                                  style: TextStyle(
                                    fontSize: 35,
                                    fontFamily: 'MadimiOne',
                                  ),
                                ),
                                Text(
                                  player1Score.toString(),
                                  style: TextStyle(
                                    fontSize: 35,
                                    fontFamily: 'MadimiOne',
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Expanded(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  playersNames[1] == ""
                                      ? "player2"
                                      : playersNames[1],
                                  style: TextStyle(
                                    fontSize: 35,
                                    fontFamily: 'MadimiOne',
                                  ),
                                ),
                                Text(
                                  player2Score.toString(),
                                  style: TextStyle(
                                    fontSize: 35,
                                    fontFamily: 'MadimiOne',
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              Expanded(
                flex: 8,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: Column(
                    children: [
                      Expanded(
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Expanded(
                              child: XoButton(
                                symbol: board[0],
                                onPress: onPress,
                                index: 0,
                              ),
                            ),
                            Expanded(
                              child: XoButton(
                                symbol: board[1],
                                onPress: onPress,
                                index: 1,
                              ),
                            ),
                            Expanded(
                              child: XoButton(
                                symbol: board[2],
                                onPress: onPress,
                                index: 2,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Expanded(
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Expanded(
                              child: XoButton(
                                symbol: board[3],
                                onPress: onPress,
                                index: 3,
                              ),
                            ),
                            Expanded(
                              child: XoButton(
                                symbol: board[4],
                                onPress: onPress,
                                index: 4,
                              ),
                            ),
                            Expanded(
                              child: XoButton(
                                symbol: board[5],
                                onPress: onPress,
                                index: 5,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Expanded(
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Expanded(
                              child: XoButton(
                                symbol: board[6],
                                onPress: onPress,
                                index: 6,
                              ),
                            ),
                            Expanded(
                              child: XoButton(
                                symbol: board[7],
                                onPress: onPress,
                                index: 7,
                              ),
                            ),
                            Expanded(
                              child: XoButton(
                                symbol: board[8],
                                onPress: onPress,
                                index: 8,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  onPress(index) {
    if (counter == 0 && gameCount == 0) {
      turn = playersNames[2];
    }
    counter++;
    if (board[index] != "") {
      return;
    } else if (turn == true) {
      board[index] = "X";
      turn = false;
    } else if (turn == false) {
      board[index] = "O";
      turn = true;
    }

    if (checkWin("X")) {
      player1Score++;
      reset();
    } else if (checkWin("O")) {
      player2Score++;
      reset();
    } else if (counter == 9) {
      if (checkWin("X")) {
        player1Score++;
      } else if (checkWin("O")) {
        player2Score++;
      }
      reset();
    }
    setState(() {});
  }

  reset() {
    board = ["", "", "", "", "", "", "", "", ""];
    counter = 0;
    gameCount++;
    setState(() {});
  }

  resetAll() {
    board = ["", "", "", "", "", "", "", "", ""];
    counter = 0;
    gameCount = 0;
    player1Score = 0;
    player2Score = 0;
    setState(() {});
  }

  checkWin(Symbol) {
    if (board[0] == (Symbol) && board[1] == (Symbol) && board[2] == (Symbol) ||
        board[3] == (Symbol) && board[4] == (Symbol) && board[5] == (Symbol) ||
        board[6] == (Symbol) && board[7] == (Symbol) && board[8] == (Symbol) ||
        board[0] == (Symbol) && board[3] == (Symbol) && board[6] == (Symbol) ||
        board[1] == (Symbol) && board[4] == (Symbol) && board[7] == (Symbol) ||
        board[2] == (Symbol) && board[5] == (Symbol) && board[8] == (Symbol) ||
        board[0] == (Symbol) && board[4] == (Symbol) && board[8] == (Symbol) ||
        board[2] == (Symbol) && board[4] == (Symbol) && board[6] == (Symbol)) {
      return true;
    } else {
      return false;
    }
  }
}
