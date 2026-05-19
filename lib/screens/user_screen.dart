import 'package:flutter/material.dart';
import '../model/increment.dart';

class Getuser extends StatefulWidget {
  final String name;
  final String text;

  const Getuser({
    super.key,
    required this.name,
    required this.text,
  });

  @override
  State<Getuser> createState() => _GetuserState();
}

class _GetuserState extends State<Getuser> {
  final TextEditingController zikarController = TextEditingController();

  Increment inc = Increment(); // create object
  int counter = 0;

  @override
  void dispose() {
    zikarController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.name),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 10),

            Text(
              "Enter your Zikar ${widget.name}",
              style: const TextStyle(fontSize: 16),
            ),

            const SizedBox(height: 10),

            TextField(
              controller: zikarController,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                hintText: 'Enter your Zikar',
              ),
            ),

            const SizedBox(height: 20),

            Center(
              child: ElevatedButton(
                onPressed: () {
                  print(zikarController.text);
                },
                child: const Text("Save"),
              ),
            ),

            const SizedBox(height: 40),

            Center(
              child: Column(
                children: [
                  const Text(
                    "Zikar Count",
                    style: TextStyle(fontSize: 18),
                  ),

                  const SizedBox(height: 10),

                  Text(
                    "$counter",
                    style: const TextStyle(
                      fontSize: 60,
                      fontWeight: FontWeight.bold,
                      color: Colors.blue,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                SizedBox(
                  width: 150,
                  height: 60,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.amber,
                      shape: const StadiumBorder(),
                    ),
                    onPressed: () {
                      if (zikarController.text.isEmpty) {
                        showDialog(
                          context: context,
                          builder: (context) => AlertDialog(
                            content: const Text('Please enter zikar first.'),
                            actions: [
                              TextButton(
                                onPressed: () => Navigator.pop(context),
                                child: const Text('OK'),
                              ),
                            ],
                          ),
                        );
                      } else {
                        setState(() {
                          counter = inc.increment();
                        });
                      }
                    },
                    child: const Icon(Icons.add, size: 35),
                  ),
                ),

                SizedBox(
                  width: 150,
                  height: 60,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.amber,
                      shape: const StadiumBorder(),
                    ),
                    onPressed: () {
                      if (counter <= 0) {
                        showDialog(
                          context: context,
                          builder: (context) => AlertDialog(
                            content: const Text('Yoiu have no zikar'),
                            actions: [
                              TextButton(
                                onPressed: () => Navigator.pop(context),
                                child: const Text('OK'),
                              ),
                            ],
                          ),
                        );
                      } else {
                        setState(() {
                          counter = inc.decrement();
                        });
                      }
                    },
                    child: const Icon(Icons.remove, size: 35),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
