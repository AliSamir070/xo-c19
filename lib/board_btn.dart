import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class BoardBtn extends StatelessWidget {
  String symbol;
  void Function(int) onClick;
  int index;
  BoardBtn({required this.symbol,required this.onClick,required this.index});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: InkWell(
        onTap: () {
          onClick(index);
        },
        child: Container(
          child: symbol.isNotEmpty
              ?SvgPicture.asset("assets/images/$symbol.svg",height: 68,width: 68,)
              :null,
        ),
      ),
    );
  }
}
