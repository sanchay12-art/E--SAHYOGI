import 'package:flutter/material.dart';

import 'src/app.dart';
import 'src/services/esahyogi_api.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key, this.api});

  final EsahyogiApi? api;

  @override
  Widget build(BuildContext context) {
    return EsahyogiApp(api: api ?? EsahyogiApi());
  }
}
