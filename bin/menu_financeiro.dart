import 'package:financeiro/financeiro.dart';

import 'entrada_terminal.dart';
import 'saida_financeira.dart';

Future<void> executarMenuFinanceiro() async {
  final servico = ServicoFinanceiro();
  print('Meu Gerenciador Financeiro');
  print('Boas-vindas! Registre suas movimentações e acompanhe seu saldo.');

  while (true) {
    _exibirMenu();
    final opcao = lerLinha('Escolha uma opção');

    try {
      switch (opcao) {
        case '1':
          await _cadastrar(servico);
        case '2':
          await exibirCarregamento('Carregando movimentações...');
          exibirMovimentacoes(servico.listar());
        case '3':
          await _filtrar(servico);
        case '4':
          await _remover(servico);
        case '5':
          await exibirCarregamento('Carregando resumo financeiro...');
          exibirResumo(servico.calcularResumo());
        case '0':
          await exibirCarregamento('Encerrando o gerenciador...');
          print('Até logo!');
          return;
        case null:
          print('Até logo!');
          return;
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

Future<void> _cadastrar(ServicoFinanceiro servico) async {
  final tipo = lerTipo();
  if (tipo == null) return;
  final descricao = lerLinha('Descrição');
  if (descricao == null) return;
  final valor = lerValor();
  if (valor == null) return;
  final categoria = lerLinha('Categoria');
  if (categoria == null) return;

  await exibirCarregamento('Cadastrando movimentação...');
  final movimentacao = servico.cadastrar(
    descricao: descricao,
    valor: valor,
    tipo: tipo,
    categoria: categoria,
  );
  print('Movimentação cadastrada com ID ${movimentacao.id}.');
}

Future<void> _filtrar(ServicoFinanceiro servico) async {
  switch (lerLinha('Filtrar por (1 = tipo, 2 = categoria)')) {
    case '1':
      final tipo = lerTipo();
      if (tipo == null) return;
      await exibirCarregamento('Filtrando movimentações...');
      exibirMovimentacoes(servico.filtrar(tipo: tipo));
    case '2':
      final categoria = lerLinha('Categoria');
      if (categoria == null) return;
      if (categoria.isEmpty) {
        throw const FormatException('Informe uma categoria.');
      }
      await exibirCarregamento('Filtrando movimentações...');
      exibirMovimentacoes(servico.filtrar(categoria: categoria));
    case null:
      return;
    default:
      print('Filtro inválido. Escolha 1 ou 2.');
  }
}

Future<void> _remover(ServicoFinanceiro servico) async {
  final id = lerId();
  if (id == null) return;

  await exibirCarregamento('Removendo movimentação...');
  if (servico.remover(id)) {
    print('Movimentação $id removida.');
  } else {
    print('Nenhuma movimentação com ID $id.');
  }
}
