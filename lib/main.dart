import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/canvas_provider.dart';
import 'providers/prototype_provider.dart';
import 'providers/selection_provider.dart';
import 'screens/editor_screen.dart';

void main() {
  runApp(const MoApp());
}

class MoApp extends StatelessWidget {
  const MoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CanvasProvider()),
        ChangeNotifierProvider(create: (_) => PrototypeProvider()),
        ChangeNotifierProvider(create: (_) => SelectionProvider()),
      ],
      child: MaterialApp(
        title: 'Mo 原型设计',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
          useMaterial3: true,
        ),
        home: const EditorScreen(),
      ),
    );
  }
}
