enum TipoMovimentacao { receita, despesa }

class Movimentacao {
  final int id;
  final String descricao;
  final double valor;
  final TipoMovimentacao tipo;
  final String categoria;

  Movimentacao({
    required this.id,
    required String descricao,
    required this.valor,
    required this.tipo,
    required String categoria,
  }) : descricao = descricao.trim(),
       categoria = categoria.trim() {
    if (this.descricao.isEmpty) {
      throw ArgumentError('Informe uma descrição.');
    }
    if (!valor.isFinite || valor <= 0) {
      throw ArgumentError('Informe um valor positivo e finito.');
    }
    if (this.categoria.isEmpty) {
      throw ArgumentError('Informe uma categoria.');
    }
  }
}
