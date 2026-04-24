import 'package:flutter/material.dart'; 
import '../models/chamado.dart';

class ChamadosProvider extends ChangeNotifier {
  final List<Chamados> _items = [];

  List<Chamados> get items => _items;

  void adicionarChamado(String campo) {
    _items.add(Chamados(campo: campo));
    notifyListeners();
  }

  void removerChamado(int index) {
    _items.removeAt(index);
    notifyListeners();
  }
}
