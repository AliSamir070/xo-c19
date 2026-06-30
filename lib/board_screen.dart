import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:xo_c19/board_btn.dart';
// states
// Untracked files
// tracked files
// ignored
class BoardScreen extends StatefulWidget {
  static const String routeName = "board";

  @override
  State<BoardScreen> createState() => _BoardScreenState();
}

class _BoardScreenState extends State<BoardScreen> {
  List<String> board = [
    "","","",
    "","","",
    "","",""
  ];

  String message = "Player 1’s Turn";

  int player1Score = 0;

  int player2Score = 0;

  String? player1Symbol;
  String? player2Symbol;
  @override
  Widget build(BuildContext context) {
    String symbol = ModalRoute.of(context)?.settings.arguments as String;
    if(symbol=="x"){
      player1Symbol = symbol;
      player2Symbol = "o";
    }else{
      player1Symbol = symbol;
      player2Symbol = "x";
    }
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
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              vertical: 25,
              horizontal: 16
            ),
            child: Column(
              spacing: 24,
              children: [
                Container(
                  padding: EdgeInsets.symmetric(
                    vertical: 18
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(44)
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Column(children: [
                        Text("Player1",style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w600
                        ),),
                        Text(player1Score.toString(),style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w600
                        )),
                      ],),
                      Column(children: [
                        Text("Player2",style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w600
                        )),
                        Text(player2Score.toString(),style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w600
                        )),
                      ],),
                    ],
                  ),
                ),
                Text(message,style: TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 36,
                  color: Colors.white
                ),),
                Expanded(
                  child: Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(44)
                    ),
                    child: Column(
                      children: [
                        Expanded(
                          child: Row(
                            children: [
                              BoardBtn(symbol: board[0],onClick: onPlay,index: 0,),
                              VerticalDivider(color: Colors.black,),
                              BoardBtn(symbol:  board[1],onClick: onPlay,index: 1),
                              VerticalDivider(color: Colors.black,),
                              BoardBtn(symbol:  board[2],onClick: onPlay,index: 2),

                            ],
                          ),
                        ),
                        Divider(color: Colors.black,height: 0,),
                        Expanded(
                          child: Row(
                            children: [
                              BoardBtn(symbol:  board[3],onClick: onPlay,index: 3),
                              VerticalDivider(color: Colors.black,),
                              BoardBtn(symbol:  board[4],onClick: onPlay,index: 4),
                              VerticalDivider(color: Colors.black,),
                              BoardBtn(symbol:  board[5],onClick: onPlay,index: 5),

                            ],
                          ),
                        ),
                        Divider(color: Colors.black,height: 0,),
                        Expanded(
                          child: Row(
                            children: [
                              BoardBtn(symbol:  board[6],onClick: onPlay,index: 6),
                              VerticalDivider(color: Colors.black,),
                              BoardBtn(symbol:  board[7],onClick: onPlay,index: 7),
                              VerticalDivider(color: Colors.black,),
                              BoardBtn(symbol:  board[8],onClick: onPlay,index: 8),

                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
  // 1 3 5 7 9    player1
  // 2 4 6 8      player2
  int playCounter = 1;
  void onPlay(int index){
    if(board[index].isNotEmpty) return;
    setState(() {
      if(playCounter.isEven){
        board[index] = player2Symbol!;
        message = "Player 1's Turn";
      }else{
        board[index] = player1Symbol!;
        message = "Player 2's Turn";
      }
      if(checkWinner(player1Symbol!)){
        player1Score+=10;
        message = "Player 1 Win";
        // reset
        resetGame();
      }else if(checkWinner(player2Symbol!)){
        player2Score+=10;
        message = "Player 2 Win";
        // reset
        resetGame();
      }else if(playCounter==9){
        message = "Draw";
        resetGame();
      }else{
        playCounter++;
      }
    });
  }
  resetGame(){
    Timer(Duration(
      seconds: 3
    ), (){
      setState(() {
        message = "Player 1's Turn";
        board = [
          "","","",
          "","","",
          "","",""
        ];
        playCounter = 1;
      });
    });
  }
  bool checkWinner(String playerSymbol){
    if(playerSymbol==board[0] && playerSymbol==board[1] && playerSymbol==board[2]){
      return true;
    }
    if(playerSymbol==board[3] && playerSymbol==board[4] && playerSymbol==board[5]){
      return true;
    }
    if(playerSymbol==board[6] && playerSymbol==board[7] && playerSymbol==board[8]){
      return true;
    }
    if(playerSymbol==board[0] && playerSymbol==board[3] && playerSymbol==board[6]){
      return true;
    }
    if(playerSymbol==board[1] && playerSymbol==board[4] && playerSymbol==board[7]){
      return true;
    }
    if(playerSymbol==board[2] && playerSymbol==board[5] && playerSymbol==board[8]){
      return true;
    }
    if(playerSymbol==board[0] && playerSymbol==board[4] && playerSymbol==board[8]){
      return true;
    }
    if(playerSymbol==board[2] && playerSymbol==board[4] && playerSymbol==board[6]){
      return true;
    }
    return false;
  }
}
