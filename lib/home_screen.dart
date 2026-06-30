import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:xo_c19/choice_btn.dart';

class HomeScreen extends StatelessWidget {
  static const String routeName = "home";
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
              colors: [
                Color(0xff00D2FF),
                Color(0xff3A7BD5)
              ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter
          )
        ),
        child: Scaffold(
          backgroundColor: Colors.transparent,
          body: Column(
            children: [
              Stack(
                alignment: Alignment.center,
                children: [
                  SvgPicture.asset(
                    "assets/images/background.svg"
                  ),
                  Text("Tic-Tac-Toe",style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w900,
                    fontSize: 40
                  ),)
                ],
              ),
              Text("Pick who goes first?",style: TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.w500
              ),),
              Padding(
                padding: const EdgeInsets.only(
                  left: 16,
                  right: 16,
                  bottom: 26,
                  top: 17
                ),
                child: Row(
                  spacing: 15,
                  children: [
                    ChoiceBtn("x"),
                    ChoiceBtn("o"),
                  ],
                ),
              )
            ],
          ),
        ));
  }
}
