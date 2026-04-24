import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/chamados_provider.dart';
import '../pages/pagina_chamados.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => ChamadosProvider(),
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Chamados',
      home: PaginaChamados(),
    );
  }
}
