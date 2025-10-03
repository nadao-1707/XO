// ignore_for_file: must_be_immutable, prefer_const_constructors_in_immutables

import 'package:flutter/material.dart';

class XoButton extends StatelessWidget {
  Function onPress;
  String symbol;
  int index;
  XoButton({super.key,required this.onPress,required this.symbol,required this.index});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () {
        onPress(index);
      },
      style: ElevatedButton.styleFrom(
        shape: ContinuousRectangleBorder(
          side: BorderSide(width: 1, color: Color(0XFF3A7BD5)),
        ),
      ),
      child: Text(symbol, style: TextStyle(fontSize: 100,fontFamily: 'MadimiOne',color: symbol==("X")?Colors.red:Colors.green)),
    );
  }
}
