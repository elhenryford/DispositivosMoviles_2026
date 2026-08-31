import 'package:flutter/material.dart';
import 'ArmaTCarritoFacilmente.dart';

class TodoLoQNecesitas extends StatelessWidget {
  const TodoLoQNecesitas({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color.fromARGB(255, 18, 32, 47),
      ),
      home: Scaffold(
        body: ListView(
          children: [
            Onboarding1(),
          ],
        ),
      ),
    );
  }
}

class Onboarding1 extends StatelessWidget {
  const Onboarding1({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 375,
          height: 812,
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            color: Colors.white,
          ),
          child: Stack(
            children: [

              // =========================
              // BOTÓN SIGUIENTE
              // =========================
              Positioned(
                left: 20,
                top: 696,
                child: GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const ArmaTCarritoFacilmente(),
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
                        'Siguiente',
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
              Positioned(
                left: 24.89,
                top: 14.50,
                child: SizedBox(
                  width: 30,
                  height: 17,
                  child: Text(
                    '9:41',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: const Color(0xFF1E1E2D),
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
              Positioned(
                left: 47,
                top: 508,
                child: SizedBox(
                  width: 282,
                  height: 78,
                  child: Text(
                    'Todo lo que necesitás',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: const Color(0xFF1E1E2D),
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
              Positioned(
                left: 52,
                top: 596,
                child: SizedBox(
                  width: 272,
                  height: 48,
                  child: Text(
                    'Explorá los productos disponibles y encuentra fácilmente lo que buscás.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: const Color(0xFF7E848D),
                      fontSize: 14,
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w400,
                      height: 1.71,
                    ),
                  ),
                ),
              ),

              // =========================
              // INDICADORES
              // =========================
              Positioned(
                left: 165,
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

              Positioned(
                left: 191,
                top: 466,
                child: Opacity(
                  opacity: 0.20,
                  child: Container(
                    width: 6,
                    height: 6,
                    decoration: ShapeDecoration(
                      color: const Color(0xFF0066FF),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(3),
                      ),
                    ),
                  ),
                ),
              ),

              Positioned(
                left: 204,
                top: 466,
                child: Opacity(
                  opacity: 0.20,
                  child: Container(
                    width: 6,
                    height: 6,
                    decoration: ShapeDecoration(
                      color: const Color(0xFF0066FF),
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
                left: 25,
                top: 98,
                child: Container(
                  width: 323,
                  height: 344,
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage("assets/images/fondo.jpg"),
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