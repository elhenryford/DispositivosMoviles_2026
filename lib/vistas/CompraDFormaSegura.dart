import 'package:flutter/material.dart';
import 'package:d_moviles/vistas/IniciarSesion.dart';

class CompraDFormaSegura extends StatelessWidget {
  const CompraDFormaSegura({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color.fromARGB(255, 18, 32, 47),
      ),
      home: Scaffold(
        body: ListView(
          children: [
            Onboarding3(),
          ],
        ),
      ),
    );
  }
}

class Onboarding3 extends StatelessWidget {
  const Onboarding3({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 375,
          height: 812,
          clipBehavior: Clip.antiAlias,
          decoration: const BoxDecoration(
            color: Colors.white,
          ),
          child: Stack(
            children: [

              // =========================
              // BOTÓN COMENZAR
              // =========================
              Positioned(
                left: 20,
                top: 698,
                child: GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            const IniciarSesion(),
                      ),
                    );
                  },
                  child: Container(
                    width: 335,
                    height: 56,
                    decoration: ShapeDecoration(
                      color: const Color(0xFF0066FF),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    child: const Center(
                      child: Text(
                        'Comenzar',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontFamily: 'Poppins',
                          fontWeight: FontWeight.w600,
                          height: 1.50,
                        ),
                      ),
                    ),
                  ),
                ),
              ),

              // =========================
              // HORA
              // =========================
              const Positioned(
                left: 24.89,
                top: 14.50,
                child: SizedBox(
                  width: 30,
                  height: 17,
                  child: Text(
                    '9:41',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Color(0xFF1E1E2D),
                      fontSize: 15,
                      fontFamily: 'SF Pro Display',
                      fontWeight: FontWeight.w600,
                      height: 1.20,
                    ),
                  ),
                ),
              ),

              // =========================
              // BATERÍA
              // =========================
              Positioned(
                left: 343,
                top: 18.92,
                child: Container(
                  width: 18,
                  height: 7.67,
                  decoration: ShapeDecoration(
                    color: const Color(0xFF1E1E2D),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(1.60),
                    ),
                  ),
                ),
              ),

              // =========================
              // TÍTULO
              // =========================
              const Positioned(
                left: 31,
                top: 508,
                child: SizedBox(
                  width: 312,
                  height: 78,
                  child: Text(
                    'Comprá de forma segura',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Color(0xFF1E1E2D),
                      fontSize: 26,
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),

              // =========================
              // DESCRIPCIÓN
              // =========================
              const Positioned(
                left: 48,
                top: 596,
                child: SizedBox(
                  width: 277,
                  height: 48,
                  child: Text(
                    'Realizá tu pago de manera sencilla y consultá tus compras cuando quieras.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Color(0xFF7E848D),
                      fontSize: 14,
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w400,
                      height: 1.71,
                    ),
                  ),
                ),
              ),

              // =========================
              // INDICADOR 1
              // =========================
              Positioned(
                left: 191,
                top: 466,
                child: Container(
                  width: 19,
                  height: 6,
                  decoration: ShapeDecoration(
                    color: const Color(0xFF0066FF),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(3),
                    ),
                  ),
                ),
              ),

              // =========================
              // INDICADOR 2
              // =========================
              Positioned(
                left: 165,
                top: 466,
                child: Opacity(
                  opacity: 0.20,
                  child: Container(
                    width: 6,
                    height: 6,
                    decoration: ShapeDecoration(
                      color: const Color(0xFF41455E),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(3),
                      ),
                    ),
                  ),
                ),
              ),

              // =========================
              // INDICADOR 3
              // =========================
              Positioned(
                left: 178,
                top: 466,
                child: Opacity(
                  opacity: 0.20,
                  child: Container(
                    width: 6,
                    height: 6,
                    decoration: ShapeDecoration(
                      color: const Color(0xFF41455E),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(3),
                      ),
                    ),
                  ),
                ),
              ),

              // =========================
              // IMAGEN
              // =========================
              Positioned(
                left: 69,
                top: 86,
                child: Container(
                  width: 245,
                  height: 368,
                  decoration: const BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage(
                        "assets/images/fondo3.jpg",
                      ),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}