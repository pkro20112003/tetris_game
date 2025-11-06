import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tetris_game/core/constants/value.dart';
import 'package:tetris_game/feature/game/game_controller.dart';
import 'package:tetris_game/shared/utils/app_sizes.dart';
import 'package:tetris_game/shared/widgets/pixel.dart';

class GameScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            "Tetris Game",
            style: TextStyle(fontWeight: FontWeight.w700, color: Colors.white),
          ),
          centerTitle: true,
        ),
        body: GetBuilder(
          init: GameController(),
          builder: (controller) {
            return controller.gameOver == false
                ? Stack(
                  alignment: Alignment.bottomCenter,
                  children: [
                    GridView.builder(
                      physics: NeverScrollableScrollPhysics(),

                      itemCount: rowLength * columnLength,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: rowLength,
                      ),
                      itemBuilder: (BuildContext context, int index) {
                        int row = (index / rowLength).floor();
                        int col = index % rowLength;
                        if (controller.currentPiece.position.contains(index)) {
                          return Pixel(
                            color: const Color.fromARGB(255, 112, 112, 2),
                          );
                        } else if (controller.gameBoard[row][col] != null) {
                          return Pixel(color: Colors.blue);
                        } else {
                          return Pixel(
                            color: const Color.fromARGB(255, 234, 202, 202),
                          );
                        }
                      },
                    ),
                    h30,
                    SizedBox(
                      width: double.infinity,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          SizedBox(
                            height: AppSizes.s50,
                            width: AppSizes.s80,
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.white,
                              ),
                              onPressed: () {
                                controller.moveLeft();
                              },
                              child: Center(
                                child: Icon(
                                  Icons.arrow_back_ios,
                                  size: AppSizes.s26,
                                  color: Colors.black,
                                ),
                              ),
                            ),
                          ),
                          CircleAvatar(
                            backgroundColor: Colors.white,
                            child: Text(
                              controller.score.toString(),
                              style: TextStyle(
                                color: Colors.black,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                          SizedBox(
                            height: AppSizes.s50,
                            width: AppSizes.s80,
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.white,
                              ),
                              onPressed: () {
                                controller.moveRight();
                              },
                              child: Center(
                                child: Icon(
                                  Icons.arrow_forward_ios,
                                  size: AppSizes.s26,
                                  color: Colors.black,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                )
                : Container(
                  width: double.infinity,
                  height: double.infinity,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        const Color.fromARGB(255, 255, 153, 1),
                        const Color.fromARGB(255, 232, 145, 14),
                        const Color.fromARGB(255, 198, 131, 31),
                        const Color.fromARGB(255, 103, 74, 31),
                      ],
                    ),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      RichText(
                        textAlign: TextAlign.center,
                        text: TextSpan(
                          text: "Your score is : \n",
                          style: TextStyle(
                            fontSize: AppSizes.s40,
                            color: Colors.white,
                          ),
                          children: [
                            TextSpan(
                              text: controller.score.toString(),
                              style: TextStyle(
                                fontSize: AppSizes.s68,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(
                        width: AppSizes.s90,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white,
                          ),
                          onPressed: () {
                            controller.playAgain();
                          },
                          child: Center(
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                vertical: AppSizes.s10,
                              ),
                              child: Icon(
                                Icons.restart_alt,
                                semanticLabel: "Re-Play",
                                size: 40,
                                color: Colors.black,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                );
          },
        ),
      ),
    );
  }
}
