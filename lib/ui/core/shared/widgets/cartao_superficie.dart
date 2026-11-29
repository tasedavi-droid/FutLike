import 'package:flutter/material.dart';

import '../themes/themes.dart';

/// Cartão da direção escura: `escuro/superficie` com borda `escuro/borda`.
class CartaoSuperficie extends StatelessWidget {
  const CartaoSuperficie({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(FutLikeSpaces.s12),
    this.raio = FutLikeRadii.cartao,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final double raio;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: padding,
      decoration: BoxDecoration(
        color: FutLikeDarkColors.superficie,
        border: Border.all(color: FutLikeDarkColors.borda),
        borderRadius: BorderRadius.all(Radius.circular(raio)),
      ),
      child: child,
    );
  }
}
