import 'package:dio/dio.dart';

final dio = Dio();
final uid = 1234;

void main() {
  dio.options.baseUrl = '127.0.0.1';
}

Future<String> new_game() async {
  final res = dio.request(
    '/new',
    data: {'uid': uid},
    options: Options(method: 'GET'),
  );
  final game_id = res
      .then((res) {
        return res.data.toString();
      })
      .catchError((err) {
        return 0.toString();
      })
      .whenComplete(() {
        print('new game started');
      });
  return game_id;
}

int game_info(Dio dio) {
  return 0;
}

int send_move(Dio dio, String move) {
  return 0;
}
