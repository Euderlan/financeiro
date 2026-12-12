import 'dart:io';

import 'package:financeiro/movimentacao.dart';

String? lerLinha(String campo) {
  stdout.write('$campo: ');
  return stdin.readLineSync()?.trim();
}

TipoMovimentacao? lerTipo() {
  return switch (lerLinha('Tipo (1 = receita, 2 = despesa)')) {
    '1' => TipoMovimentacao.receita,
    '2' => TipoMovimentacao.despesa,
    null => null,
    _ => throw const FormatException('Tipo inválido. Escolha 1 ou 2.'),
  };
}

double? lerValor() {
  final entrada = lerLinha('Valor em reais');
  if (entrada == null) return null;

  final valor = double.tryParse(entrada.replaceAll(',', '.'));
  if (valor == null) {
    throw const FormatException('Valor inválido. Digite um número.');
  }
  return valor;
}

int? lerId() {
  final entrada = lerLinha('ID da movimentação');
  if (entrada == null) return null;

  final id = int.tryParse(entrada, radix: 10);
  if (id == null || id <= 0) {
    throw const FormatException('ID inválido. Digite um inteiro positivo.');
  }
  return id;
}
