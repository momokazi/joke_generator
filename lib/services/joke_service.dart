import 'package:dio/dio.dart';
import '../models/joke_model.dart';

class JokeService {
  final Dio _dio = Dio();
  // Fetching specifically programming jokes
  final String url =
      'https://official-joke-api.appspot.com/jokes/programming/random';

  Future<Joke> getRandomJoke() async {
    try {
      final response = await _dio.get(url);
      // The API returns a List containing one object, so we access index [0]
      // Example response: [{"id": 18, "type": "programming", "setup": "...", "punchline": "..."}]
      final List<dynamic> data = response.data;
      return Joke.fromJson(data[0]);
    } catch (e) {
      throw Exception('Failed to get a laugh: $e');
    }
  }
}
