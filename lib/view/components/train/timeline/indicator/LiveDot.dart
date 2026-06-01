import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class LiveDot extends StatelessWidget{

  const LiveDot({super.key});

  @override
  Widget build(BuildContext context) {

    return Container(
      width: 16,
      height: 16,
      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.circular(8),
      ),
    );
  }




}