import 'dart:io';

import 'package:financeiro/financeiro.dart';

void main() {
  final servico = ServicoFinanceiro();
  print('Meu Gerenciador Financeiro');
  print('Boas-vindas! Registre suas movimentações e acompanhe seu saldo.');

  while (true) {
    _exibirMenu();
    final opcao = _lerLinha('Escolha uma opção');
    if (opcao == null || opcao == '0') {
      print('Até logo!');
      return;
    }

    try {
      switch (opcao) {
        case '1':
          _cadastrar(servico);
        case '2':
          _exibirMovimentacoes(servico.listar());
        case '3':
          _filtrar(servico);
        case '4':
          _remover(servico);
        case '5':
          _exibirResumo(servico.calcularResumo());
        default:
          print('Opção inválida. Escolha uma opção do menu.');
      }
    } on FormatException catch (erro) {
      print(erro.message);
    } on ArgumentError catch (erro) {
      print(erro.message);
    }
  }
}

void _exibirMenu() {
  print('''

1. Cadastrar movimentação
2. Listar movimentações
3. Filtrar movimentações
4. Remover movimentação
5. Consultar resumo financeiro
0. Sair''');
}

String? _lerLinha(String campo) {
  stdout.write('$campo: ');
  return stdin.readLineSync()?.trim();
}

TipoMovimentacao? _lerTipo() {
  return switch (_lerLinha('Tipo (1 = receita, 2 = despesa)')) {
    '1' => TipoMovimentacao.receita,
    '2' => TipoMovimentacao.despesa,
    null => null,
    _ => throw const FormatException('Tipo inválido. Escolha 1 ou 2.'),
  };
}

void _cadastrar(ServicoFinanceiro servico) {
  final tipo = _lerTipo();
  if (tipo == null) return;
  final descricao = _lerLinha('Descrição');
  if (descricao == null) return;
  final valorDigitado = _lerLinha('Valor em reais');
  if (valorDigitado == null) return;
  final valor = double.tryParse(valorDigitado.replaceAll(',', '.'));
  if (valor == null) {
    throw const FormatException('Valor inválido. Digite um número.');
  }
  final categoria = _lerLinha('Categoria');
  if (categoria == null) return;

  final movimentacao = servico.cadastrar(
    descricao: descricao,
    valor: valor,
    tipo: tipo,
    categoria: categoria,
  );
  print('Movimentação cadastrada com ID ${movimentacao.id}.');
}

void _exibirMovimentacoes(List<Movimentacao> movimentacoes) {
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

void _filtrar(ServicoFinanceiro servico) {
  switch (_lerLinha('Filtrar por (1 = tipo, 2 = categoria)')) {
    case '1':
      final tipo = _lerTipo();
      if (tipo != null) _exibirMovimentacoes(servico.filtrar(tipo: tipo));
    case '2':
      final categoria = _lerLinha('Categoria');
      if (categoria == null) return;
      if (categoria.isEmpty) {
        throw const FormatException('Informe uma categoria.');
      }
      _exibirMovimentacoes(servico.filtrar(categoria: categoria));
    case null:
      return;
    default:
      print('Filtro inválido. Escolha 1 ou 2.');
  }
}

void _remover(ServicoFinanceiro servico) {
  final entrada = _lerLinha('ID da movimentação');
  if (entrada == null) return;
  final id = int.tryParse(entrada, radix: 10);
  if (id == null || id <= 0) {
    throw const FormatException('ID inválido. Digite um inteiro positivo.');
  }
  if (servico.remover(id)) {
    print('Movimentação $id removida.');
  } else {
    print('Nenhuma movimentação com ID $id.');
  }
}

void _exibirResumo(ResumoFinanceiro resumo) {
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
