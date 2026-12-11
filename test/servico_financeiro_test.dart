import 'package:financeiro/financeiro.dart';
import 'package:test/test.dart';

void main() {
  late ServicoFinanceiro servico;

  Movimentacao cadastrar({
    String descricao = 'Compra de mercado',
    double valor = 25.50,
    TipoMovimentacao tipo = TipoMovimentacao.despesa,
    String categoria = 'Alimentação',
  }) {
    return servico.cadastrar(
      descricao: descricao,
      valor: valor,
      tipo: tipo,
      categoria: categoria,
    );
  }

  setUp(() => servico = ServicoFinanceiro());

  test('cadastra e lista movimentações com identificadores únicos', () {
    final receita = cadastrar(
      descricao: ' Trabalho avulso ',
      valor: 100,
      tipo: TipoMovimentacao.receita,
      categoria: ' Serviços ',
    );
    final despesa = cadastrar();

    expect(servico.listar(), [receita, despesa]);
    expect(receita.id, 1);
    expect(despesa.id, 2);
    expect(receita.descricao, 'Trabalho avulso');
    expect(receita.categoria, 'Serviços');
    expect(receita.valor, 100);
    expect(receita.tipo, TipoMovimentacao.receita);
  });

  test('filtra por tipo, categoria ou ambos', () {
    final receita = cadastrar(tipo: TipoMovimentacao.receita);
    final alimentacao = cadastrar();
    final transporte = cadastrar(categoria: 'Transporte');

    expect(servico.filtrar(tipo: TipoMovimentacao.receita), [receita]);
    expect(servico.filtrar(tipo: TipoMovimentacao.despesa), [
      alimentacao,
      transporte,
    ]);
    expect(servico.filtrar(categoria: ' ALIMENTAÇÃO '), [receita, alimentacao]);
    expect(
      servico.filtrar(tipo: TipoMovimentacao.despesa, categoria: 'Alimentação'),
      [alimentacao],
    );
    expect(servico.filtrar(categoria: 'Saúde'), isEmpty);
  });

  test('agrupa despesas e recalcula o saldo após remoção', () {
    cadastrar(valor: 50, tipo: TipoMovimentacao.receita);
    final mercado = cadastrar(valor: 40.25);
    cadastrar(valor: 20.25, categoria: 'alimentação');
    cadastrar(valor: 10, categoria: 'Transporte');

    final antes = servico.calcularResumo();
    expect(antes.totalReceitas, 50);
    expect(antes.totalDespesas, 70.50);
    expect(antes.saldo, -20.50);
    expect(antes.gastosPorCategoria, {'Alimentação': 60.50, 'Transporte': 10});

    expect(servico.remover(mercado.id), isTrue);
    expect(servico.remover(mercado.id), isFalse);
    final depois = servico.calcularResumo();
    expect(depois.totalReceitas, 50);
    expect(depois.totalDespesas, 30.25);
    expect(depois.saldo, 19.75);
    expect(depois.gastosPorCategoria, {'alimentação': 20.25, 'Transporte': 10});
    expect(cadastrar().id, 5);
  });

  test('rejeita dados inválidos sem alterar a lista', () {
    for (final valor in [0.0, -1.0, double.nan, double.infinity]) {
      expect(() => cadastrar(valor: valor), throwsArgumentError);
    }
    expect(() => cadastrar(descricao: '  '), throwsArgumentError);
    expect(() => cadastrar(categoria: '  '), throwsArgumentError);

    expect(servico.listar(), isEmpty);
    expect(servico.calcularResumo().saldo, 0);
    expect(servico.calcularResumo().gastosPorCategoria, isEmpty);
    expect(cadastrar().id, 1);
  });
}
