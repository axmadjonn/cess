import 'package:flutter_chess_board/flutter_chess_board.dart';
import 'package:material_ui/material_ui.dart';

import 'logic.dart';




void main() {
  runApp(Cess());
}

class Cess extends StatelessWidget {
  const Cess({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: CessHome(), debugShowCheckedModeBanner: false);
  }
}

class CessHome extends StatefulWidget {
  const CessHome({super.key});

  @override
  State<CessHome> createState() => _CessHomeState();
}

class _CessHomeState extends State<CessHome> {
  final controller = ChessBoardController();

  @override
  void initState() {
    super.initState();
    controller.addListener(() {});
  }

  @override
  void dispose() {
    super.dispose();
    controller.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('cess'), centerTitle: true),
      backgroundColor: Colors.grey,

      body: Column(
        children: [
          Container(height: 200, width: double.infinity, color: Colors.black45),
          Expanded(
            child: Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 20,
                ),
                child: ChessBoard(
                  controller: controller,
                  boardColor: BoardColor.brown,
                ),
              ),
            ),
          ),
          Container(height: 200, width: double.infinity, color: Colors.black45),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.add),
        onPressed: () => {new_game()},
      ),
    );
  }
}
