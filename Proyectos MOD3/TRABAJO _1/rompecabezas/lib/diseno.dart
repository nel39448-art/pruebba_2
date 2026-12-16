import 'dart:ui';
import 'package:flutter/material.dart';

/// diseño de la app: paleta, gradientes y componentes reutilizables

class Paleta {
  static const fondoTop = Color(0xFF1A0B2E);
  static const fondoMid = Color(0xFF2D1B4E);
  static const fondoBot = Color(0xFF0F0524);

  static const coral = Color(0xFFFF6B6B);
  static const rosa = Color(0xFFFF5E9C);
  static const ambar = Color(0xFFFFC857);
  static const turquesa = Color(0xFF36D1DC);
  static const violeta = Color(0xFF9D4EDD);

  static const textoClaro = Color(0xFFF3ECFF);
  static const textoTenue = Color(0xFFB9A9D6);

  static const gradFicha = LinearGradient(
    colors: [violeta, rosa],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const gradBoton = LinearGradient(
    colors: [coral, rosa],
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
  );

  static const gradBotonIA = LinearGradient(
    colors: [turquesa, violeta],
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
  );
}

/// Fondo de pantalla
class FondoCosmico extends StatelessWidget {
  final Widget child;
  const FondoCosmico({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Paleta.fondoTop, Paleta.fondoMid, Paleta.fondoBot],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Stack(
        children: [
          Positioned(top: -90, left: -70, child: _mancha(Paleta.violeta, 260)),
          Positioned(top: 140, right: -100, child: _mancha(Paleta.turquesa, 220)),
          Positioned(bottom: -120, left: -50, child: _mancha(Paleta.coral, 280)),
          Positioned(bottom: 60, right: -60, child: _mancha(Paleta.ambar, 180)),
          child,
        ],
      ),
    );
  }

  Widget _mancha(Color color, double tam) {
    return IgnorePointer(
      child: Container(
        width: tam,
        height: tam,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: RadialGradient(
            colors: [
              color.withValues(alpha: 0.50),
              color.withValues(alpha: 0.0),
            ],
          ),
        ),
      ),
    );
  }
}

/// Panel con efecto de vidrio esmerilado
class PanelVidrio extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final double radio;
  const PanelVidrio({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(16),
    this.radio = 24,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(radio),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 14, sigmaY: 14),
        child: Container(
          padding: padding,
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.07),
            borderRadius: BorderRadius.circular(radio),
            border: Border.all(color: Colors.white.withValues(alpha: 0.15)),
          ),
          child: child,
        ),
      ),
    );
  }
}

/// Botón de acción
class BotonAccion extends StatelessWidget {
  final IconData icono;
  final String texto;
  final VoidCallback? onTap;
  final Gradient gradiente;
  final bool cargando;

  const BotonAccion({
    super.key,
    required this.icono,
    required this.texto,
    required this.onTap,
    required this.gradiente,
    this.cargando = false,
  });

  @override
  Widget build(BuildContext context) {
    final habilitado = onTap != null;
    return Opacity(
      opacity: habilitado ? 1 : 0.5,
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: gradiente,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: gradiente.colors.last.withValues(alpha: 0.45),
              blurRadius: 16,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            borderRadius: BorderRadius.circular(18),
            onTap: onTap,
            child: Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  cargando
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : Icon(icono, color: Colors.white, size: 20),
                  const SizedBox(width: 10),
                  Text(
                    texto,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                      fontSize: 15,
                      letterSpacing: 0.3,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
