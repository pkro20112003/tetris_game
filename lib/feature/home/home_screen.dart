import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tetris_game/core/routes/app_pages.dart';
import 'package:tetris_game/feature/home/home_controller.dart';
import 'package:tetris_game/shared/utils/app_sizes.dart';

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: double.infinity,
        width: double.infinity,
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
                text: "Welcome to \n",
                style: TextStyle(fontSize: AppSizes.s18, color: Colors.white),
                children: [
                  TextSpan(
                    text: "Tetris Game",
                    style: TextStyle(
                      fontSize: AppSizes.s56,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
            h30,
            GetBuilder(
              init: HomeController(),
              builder: (controller) {
                return SizedBox(
                  height: AppSizes.s50,
                  child:
                      controller.isVisible
                          ? ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.white,
                            ),
                            onPressed: () {
                              Get.toNamed(Routes.GAME);
                            },
                            child: Center(
                              child: Text(
                                "Get Started!",
                                style: TextStyle(
                                  fontWeight: FontWeight.w600,
                                  fontSize: AppSizes.s26,
                                  color: Colors.black,
                                ),
                              ),
                            ),
                          )
                          : CircularProgressIndicator(),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
