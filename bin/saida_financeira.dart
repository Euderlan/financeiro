import 'dart:io';

import 'package:financeiro/financeiro.dart';

Future<void> exibirCarregamento(String mensagem) async {
  print(mensagem);
  await stdout.flush();
  await Future<void>.delayed(const Duration(seconds: 1));
}

void exibirMovimentacoes(List<Movimentacao> movimentacoes) {
  if (movimentacoes.isEmpty) {
    print('Nenhuma movimentação encontrada.');
    return;
  }

  for (final item in movimentacoes) {
    print(
      'ID ${item.id} | ${item.tipo.name} | ${item.descricao} | '
      '${item.categoria} | ${_formatarReais(item.valor)}',
    );
  }
}

void exibirResumo(ResumoFinanceiro resumo) {
  print('Total de receitas: ${_formatarReais(resumo.totalReceitas)}');
  print('Total de despesas: ${_formatarReais(resumo.totalDespesas)}');
  print('Saldo: ${_formatarReais(resumo.saldo)}');
  print('Gastos por categoria:');
  if (resumo.gastosPorCategoria.isEmpty) {
    print('Nenhuma despesa registrada.');
  }
  for (final gasto in resumo.gastosPorCategoria.entries) {
    print('${gasto.key}: ${_formatarReais(gasto.value)}');
  }
}

String _formatarReais(double valor) {
  final sinal = valor < 0 ? '-' : '';
  final quantia = valor.abs().toStringAsFixed(2).replaceAll('.', ',');
  return '${sinal}R\$ $quantia';
}
