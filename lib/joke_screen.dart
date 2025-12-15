import 'package:flutter/material.dart';
import '../services/joke_service.dart';
import '../models/joke_model.dart';

class JokeScreen extends StatefulWidget {
  const JokeScreen({super.key});

  @override
  State<JokeScreen> createState() => _JokeScreenState();
}

class _JokeScreenState extends State<JokeScreen> {
  final JokeService jokeService = JokeService();
  Joke? currentJoke;
  bool isLoading = true;
  bool showPunchline = false; // State variable to control visibility

  @override
  void initState() {
    super.initState();
    fetchJoke();
  }

  void fetchJoke() async {
    setState(() {
      isLoading = true;
      showPunchline = false; // Reset the reveal state for the new joke
    });

    try {
      final joke = await jokeService.getRandomJoke();
      setState(() {
        currentJoke = joke;
        isLoading = false;
      });
    } catch (e) {
      setState(() => isLoading = false);
      print(e);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueGrey[50], // Nice subtle background
      appBar: AppBar(
        title: const Text('DevJokes 🤓'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: isLoading
              ? const CircularProgressIndicator()
              : currentJoke == null
              ? const Text("Failed to load joke")
              : Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // The Setup Card
                    Card(
                      elevation: 8,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(30.0),
                        child: Column(
                          children: [
                            const Text(
                              "SETUP",
                              style: TextStyle(
                                color: Colors.grey,
                                letterSpacing: 1.5,
                                fontSize: 12,
                              ),
                            ),
                            const SizedBox(height: 10),
                            Text(
                              currentJoke!.setup,
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 30),

                    // The Interaction Area
                    if (!showPunchline)
                      ElevatedButton(
                        onPressed: () {
                          setState(() {
                            showPunchline = true;
                          });
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.indigo,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 30,
                            vertical: 15,
                          ),
                        ),
                        child: const Text(
                          "Tell me the answer! 🤔",
                          style: TextStyle(fontSize: 18),
                        ),
                      )
                    else ...[
                      // The Punchline (Revealed)
                      Text(
                        currentJoke!.punchline,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 28,
                          color: Colors.indigo,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      const SizedBox(height: 40),
                      OutlinedButton.icon(
                        onPressed: fetchJoke,
                        icon: const Icon(Icons.refresh),
                        label: const Text("Next Joke"),
                      ),
                    ],
                  ],
                ),
        ),
      ),
    );
  }
}
