/// Atributos do atleta, na ordem da tela "Distribuir pontos" do Figma.
enum Atributo {
  marcacao('Marcação'),
  passe('Passe'),
  visao('Visão'),
  velocidade('Velocidade'),
  forca('Força'),
  finalizacao('Finalização');

  const Atributo(this.nome);

  final String nome;
}
