import 'movimentacao.dart';

class ServicoFinanceiro {
  final List<Movimentacao> _movimentacoes = [];
  int _proximoId = 1;

  Movimentacao cadastrar({
    required String descricao,
    required double valor,
    required TipoMovimentacao tipo,
    required String categoria,
  }) {
    final movimentacao = Movimentacao(
      id: _proximoId,
      descricao: descricao,
      valor: valor,
      tipo: tipo,
      categoria: categoria,
    );
    _movimentacoes.add(movimentacao);
    _proximoId++;
    return movimentacao;
  }

  List<Movimentacao> listar() => List.unmodifiable(_movimentacoes);

  List<Movimentacao> filtrar({TipoMovimentacao? tipo, String? categoria}) {
    final categoriaProcurada = categoria?.trim().toLowerCase();
    return _movimentacoes.where((movimentacao) {
      final mesmoTipo = tipo == null || movimentacao.tipo == tipo;
      final mesmaCategoria =
          categoriaProcurada == null ||
          movimentacao.categoria.toLowerCase() == categoriaProcurada;
      return mesmoTipo && mesmaCategoria;
    }).toList();
  }

  bool remover(int id) {
    final indice = _movimentacoes.indexWhere((item) => item.id == id);
    if (indice == -1) return false;

    _movimentacoes.removeAt(indice);
    return true;
  }

  ResumoFinanceiro calcularResumo() {
    var totalReceitas = 0.0;
    var totalDespesas = 0.0;
    final gastosPorCategoria = <String, double>{};
    final nomesDeCategorias = <String, String>{};

    for (final movimentacao in _movimentacoes) {
      if (movimentacao.tipo == TipoMovimentacao.receita) {
        totalReceitas += movimentacao.valor;
      } else {
        totalDespesas += movimentacao.valor;
        final categoria = nomesDeCategorias.putIfAbsent(
          movimentacao.categoria.toLowerCase(),
          () => movimentacao.categoria,
        );
        gastosPorCategoria.update(
          categoria,
          (total) => total + movimentacao.valor,
          ifAbsent: () => movimentacao.valor,
        );
      }
    }

    return ResumoFinanceiro(
      totalReceitas: totalReceitas,
      totalDespesas: totalDespesas,
      gastosPorCategoria: gastosPorCategoria,
    );
  }
}

class ResumoFinanceiro {
  final double totalReceitas;
  final double totalDespesas;
  final Map<String, double> gastosPorCategoria;

  ResumoFinanceiro({
    required this.totalReceitas,
    required this.totalDespesas,
    required Map<String, double> gastosPorCategoria,
  }) : gastosPorCategoria = Map.unmodifiable(gastosPorCategoria);

  double get saldo => totalReceitas - totalDespesas;
}
