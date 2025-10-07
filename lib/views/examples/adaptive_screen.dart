import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';

class AdaptiveScreen extends StatelessWidget {
  const AdaptiveScreen({Key? key}) : super(key: key);

  bool get _isCupertino => defaultTargetPlatform == TargetPlatform.iOS || defaultTargetPlatform == TargetPlatform.macOS;

  @override
  Widget build(BuildContext context) {
    if (_isCupertino) {
      return CupertinoPageScaffold(
        navigationBar: const CupertinoNavigationBar(middle: Text('Adaptive (Cupertino)')),
        child: Center(
          child: CupertinoButton.filled(
            onPressed: () {},
            child: const Text('Cupertino Button'),
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Adaptive (Material)')),
      body: Center(
        child: ElevatedButton(
          onPressed: () {},
          child: const Text('Material Button'),
        ),
      ),
    );
  }
}


