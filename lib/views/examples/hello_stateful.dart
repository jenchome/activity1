import 'package:flutter/material.dart';
import '../../widgets/app_button.dart';

class HelloStateful extends StatefulWidget {
  const HelloStateful({Key? key}) : super(key: key);

  @override
  State<HelloStateful> createState() => _HelloStatefulState();
}

class _HelloStatefulState extends State<HelloStateful> {
  int counter = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Hello (Stateful)')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            const Text('Hello World!', style: TextStyle(fontSize: 24)),
            const SizedBox(height: 16),
            Text('Counter: $counter', style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 16),
            AppButton(
              label: 'Increment',
              onPressed: () => setState(() => counter++),
            ),
          ],
        ),
      ),
    );
  }
}


