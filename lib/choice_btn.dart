import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:xo_c19/board_screen.dart';

class ChoiceBtn extends StatelessWidget {
  String symbol;
  ChoiceBtn(this.symbol);

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: InkWell(
        onTap: () {
          Navigator.of(context).pushNamed(BoardScreen.routeName,arguments:symbol);
        },
        child: Container(
          padding: EdgeInsets.symmetric(
            vertical: 39
          ),
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(32),
              color: Colors.white
          ),
          child: SvgPicture.asset("assets/images/$symbol.svg",height: 86,width: 86,),
        ),
      ),
    );
  }
}
