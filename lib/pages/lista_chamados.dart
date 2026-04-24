import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/chamados_provider.dart';

class ListaChamados extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final chamados = Provider.of<ChamadosProvider>(context).items;

    return Scaffold(
      appBar: AppBar(title: Text('Listagem de Chamados')),
      body: chamados.isEmpty
          ? Center(child: Text('Nenhum chamado aberto.'))
          : ListView.builder(
              itemCount: chamados.length,
              itemBuilder: (context, index) {
                return ListTile(
                  title: Text(chamados[index].campo),
                  trailing: IconButton(
                    icon: Icon(Icons.delete),
                    onPressed: () => Provider.of<ChamadosProvider>(context, listen: false)
                        .removerChamado(index),
                  ),
                );
              },
            ),
    );
  }
}
