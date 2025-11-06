import 'dart:async';
import 'dart:math';
import 'package:get/get.dart';
import 'package:tetris_game/core/constants/value.dart';
import 'package:tetris_game/core/services/piece.dart';

class GameController extends GetxController {
  int score = 0;
  Piece currentPiece = Piece(Tetromino.I);
  Duration frameRate = const Duration(milliseconds: 800);
  bool gameOver = false;
  Timer? gameTimer;

  List<List<Tetromino?>> gameBoard = List.generate(
    columnLength,
    (i) => List.generate(rowLength, (j) => null),
  );
  @override
  void onInit() {
    startGame();
    super.onInit();
  }

  void startGame() {
    currentPiece.initializePiece();
    gameLoop(frameRate);
  }

  void moveLeft() {
    if (!checkCollision(Direction.left)) {
      currentPiece.movePiece(Direction.left);
      update();
    }
  }

  void moveRight() {
    if (!checkCollision(Direction.right)) {
      currentPiece.movePiece(Direction.right);
      update();
    }
  }

  bool checkGameOver() {
    for (int c = 0; c < rowLength; c++) {
      if (gameBoard[0][c] != null) {
        gameOver = true;
        gameTimer?.cancel();

        return true;
      }
    }
    return false;
  }

  bool checkCollision(Direction direction) {
    for (int i = 0; i < currentPiece.position.length; i++) {
      int row = (currentPiece.position[i] / rowLength).floor();
      int col = currentPiece.position[i] % rowLength;

      if (direction == Direction.left) {
        col -= 1;
      } else if (direction == Direction.right) {
        col += 1;
      } else if (direction == Direction.down) {
        row += 1;
      }
      if (row >= columnLength || col < 0 || col >= rowLength) {
        return true;
      }
      if (row >= 0 && gameBoard[row][col] != null) {
        return true;
      }
    }
    return false;
  }

  void checkLanding() {
    if (checkCollision(Direction.down)) {
      for (int i = 0; i < currentPiece.position.length; i++) {
        int row = (currentPiece.position[i] / rowLength).floor();
        int col = currentPiece.position[i] % rowLength;
        if (row >= 0 && col >= 0) {
          gameBoard[row][col] = currentPiece.type;
        }
      }
      createNewPiece();
      clearLines();
      checkGameOver();
    }
  }

  void createNewPiece() {
    Random rand = Random();
    Tetromino randomType =
        Tetromino.values[rand.nextInt(Tetromino.values.length)];
    currentPiece = Piece(randomType);
    currentPiece.initializePiece();
  }

  void clearLines() {
    int linesCleared = 0;

    for (int r = columnLength - 1; r >= 0; r--) {
      bool rowIsFull = true;
      for (int c = 0; c < rowLength; c++) {
        if (gameBoard[r][c] == null) {
          rowIsFull = false;
          break;
        }
      }

      if (rowIsFull) {
        linesCleared++;
        for (int i = r; i > 0; i--) {
          gameBoard[i] = List.from(gameBoard[i - 1]);
        }

        gameBoard[0] = List.generate(rowLength, (j) => null);

        r++;
      }
    }

    if (linesCleared > 0) {
      switch (linesCleared) {
        case 1:
          score += 100;
          break;
        case 2:
          score += 300;
          break;
        case 3:
          score += 500;
          break;
        case 4:
          score += 800;
          break;
      }
    }
  }

  void playAgain() {
    gameBoard = List.generate(
      columnLength,
      (i) => List.generate(rowLength, (j) => null),
    );

    score = 0;
    gameOver = false;

    startGame();

    update();
  }

  void gameLoop(Duration frameRate) {
    gameTimer = Timer.periodic(frameRate, (timer) {
      if (gameOver) {
        timer.cancel();
        return;
      }

      checkLanding();

      if (!checkCollision(Direction.down)) {
        currentPiece.movePiece(Direction.down);
      }
      update();
    });
  }
}
