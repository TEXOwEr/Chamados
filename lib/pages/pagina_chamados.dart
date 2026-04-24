import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/chamados_provider.dart';
import '../pages/lista_chamados.dart';

class PaginaChamados extends StatefulWidget {
  @override
  _PaginaChamadosState createState() => _PaginaChamadosState();
}

class _PaginaChamadosState extends State<PaginaChamados> {
  final TextEditingController _controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ChamadosProvider>(context, listen: false);

    return Scaffold(
      appBar: AppBar(
        title: Text('Abertura de Chamados'),
        actions: [
          IconButton(
            icon: Icon(Icons.list),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => ListaChamados()),
              );
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              decoration: InputDecoration(labelText: 'Descreva o chamado'),
            ),
            TextButton(
              onPressed: () {
                if (_controller.text.trim().isNotEmpty) {
                  provider.adicionarChamado(_controller.text.trim());
                  _controller.clear();
                }
              },
              child: Text('Abrir Chamado'),
            ),
          ],
        ),
      ),
    );
  }
}
