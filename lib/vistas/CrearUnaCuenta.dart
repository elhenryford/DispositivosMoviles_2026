
import 'package:flutter/material.dart';

class CrearUnaCuenta extends StatelessWidget {
  const CrearUnaCuenta({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color.fromARGB(255, 18, 32, 47),
      ),
      home: Scaffold(
        body: ListView(children: [
          Registro(),
        ]),
      ),
    );
  }
}

class Registro extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 375,
          height: 812,
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(color: Colors.white),
          child: Stack(
            children: [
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
              Positioned(
                left: 17,
                top: 695,
                child: Container(
                  width: 335,
                  height: 56,
                  decoration: ShapeDecoration(
                    color: const Color(0xFF0066FF),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                ),
              ),
              Positioned(
                left: 138.50,
                top: 711,
                child: Text(
                  'Registrarse',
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
              Positioned(
                left: 17,
                top: 353,
                child: Text(
                  'Número de teléfono',
                  style: TextStyle(
                    color: const Color(0xFFA2A2A7),
                    fontSize: 14,
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w400,
                    height: 1,
                  ),
                ),
              ),
              Positioned(
                left: 55,
                top: 387,
                child: Text(
                  '+59897242255',
                  style: TextStyle(
                    color: const Color(0xFF1E1E2D),
                    fontSize: 14,
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w400,
                    height: 1,
                  ),
                ),
              ),
              Positioned(
                left: 17,
                top: 437,
                child: SizedBox(
                  width: 99,
                  height: 16,
                  child: Text(
                    'Email ',
                    style: TextStyle(
                      color: const Color(0xFFA2A2A7),
                      fontSize: 14,
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w400,
                      height: 1,
                    ),
                  ),
                ),
              ),
              Positioned(
                left: 55,
                top: 471,
                child: Text(
                  'persona@gmai.com',
                  style: TextStyle(
                    color: const Color(0xFF1E1E2D),
                    fontSize: 14,
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w400,
                    height: 1,
                  ),
                ),
              ),
              Positioned(
                left: 17,
                top: 468,
                child: Container(
                  width: 22,
                  height: 22,
                  clipBehavior: Clip.antiAlias,
                  decoration: BoxDecoration(),
                  child: Stack(
                    children: [
                      Positioned(
                        left: 2.75,
                        top: 4.58,
                        child: Container(
                          width: 16.51,
                          height: 12.84,
                          decoration: ShapeDecoration(
                            shape: RoundedRectangleBorder(
                              side: BorderSide(
                                width: 1.30,
                                strokeAlign: BorderSide.strokeAlignCenter,
                                color: const Color(0xFFA2A2A7),
                              ),
                              borderRadius: BorderRadius.circular(3),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Positioned(
                left: 17,
                top: 521,
                child: Text(
                  'Contraseña',
                  style: TextStyle(
                    color: const Color(0xFFA2A2A7),
                    fontSize: 14,
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w400,
                    height: 1,
                  ),
                ),
              ),
              Positioned(
                left: 55,
                top: 560,
                child: Container(
                  width: 6,
                  height: 6,
                  decoration: ShapeDecoration(
                    color: const Color(0xFF1E1E2D),
                    shape: OvalBorder(),
                  ),
                ),
              ),
              Positioned(
                left: 66,
                top: 560,
                child: Container(
                  width: 6,
                  height: 6,
                  decoration: ShapeDecoration(
                    color: const Color(0xFF1E1E2D),
                    shape: OvalBorder(),
                  ),
                ),
              ),
              Positioned(
                left: 77,
                top: 560,
                child: Container(
                  width: 6,
                  height: 6,
                  decoration: ShapeDecoration(
                    color: const Color(0xFF1E1E2D),
                    shape: OvalBorder(),
                  ),
                ),
              ),
              Positioned(
                left: 88,
                top: 560,
                child: Container(
                  width: 6,
                  height: 6,
                  decoration: ShapeDecoration(
                    color: const Color(0xFF1E1E2D),
                    shape: OvalBorder(),
                  ),
                ),
              ),
              Positioned(
                left: 99,
                top: 560,
                child: Container(
                  width: 6,
                  height: 6,
                  decoration: ShapeDecoration(
                    color: const Color(0xFF1E1E2D),
                    shape: OvalBorder(),
                  ),
                ),
              ),
              Positioned(
                left: 110,
                top: 560,
                child: Container(
                  width: 6,
                  height: 6,
                  decoration: ShapeDecoration(
                    color: const Color(0xFF1E1E2D),
                    shape: OvalBorder(),
                  ),
                ),
              ),
              Positioned(
                left: 121,
                top: 560,
                child: Container(
                  width: 6,
                  height: 6,
                  decoration: ShapeDecoration(
                    color: const Color(0xFF1E1E2D),
                    shape: OvalBorder(),
                  ),
                ),
              ),
              Positioned(
                left: 132,
                top: 560,
                child: Container(
                  width: 6,
                  height: 6,
                  decoration: ShapeDecoration(
                    color: const Color(0xFF1E1E2D),
                    shape: OvalBorder(),
                  ),
                ),
              ),
              Positioned(
                left: 330,
                top: 552,
                child: Container(
                  width: 22,
                  height: 22,
                  clipBehavior: Clip.antiAlias,
                  decoration: BoxDecoration(),
                  child: Stack(),
                ),
              ),
              Positioned(
                left: 17,
                top: 552,
                child: Container(
                  width: 22,
                  height: 22,
                  clipBehavior: Clip.antiAlias,
                  decoration: BoxDecoration(),
                  child: Stack(
                    children: [
                      Positioned(
                        left: 0,
                        top: 0,
                        child: Container(
                          width: 22,
                          height: 22,
                          decoration: BoxDecoration(border: Border.all(width: 1)),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Positioned(
                left: 17,
                top: 605,
                child: Text(
                  'Confirmar Contraseña',
                  style: TextStyle(
                    color: const Color(0xFFA2A2A7),
                    fontSize: 14,
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w400,
                    height: 1,
                  ),
                ),
              ),
              Positioned(
                left: 55,
                top: 644,
                child: Container(
                  width: 6,
                  height: 6,
                  decoration: ShapeDecoration(
                    color: const Color(0xFF1E1E2D),
                    shape: OvalBorder(),
                  ),
                ),
              ),
              Positioned(
                left: 66,
                top: 644,
                child: Container(
                  width: 6,
                  height: 6,
                  decoration: ShapeDecoration(
                    color: const Color(0xFF1E1E2D),
                    shape: OvalBorder(),
                  ),
                ),
              ),
              Positioned(
                left: 77,
                top: 644,
                child: Container(
                  width: 6,
                  height: 6,
                  decoration: ShapeDecoration(
                    color: const Color(0xFF1E1E2D),
                    shape: OvalBorder(),
                  ),
                ),
              ),
              Positioned(
                left: 88,
                top: 644,
                child: Container(
                  width: 6,
                  height: 6,
                  decoration: ShapeDecoration(
                    color: const Color(0xFF1E1E2D),
                    shape: OvalBorder(),
                  ),
                ),
              ),
              Positioned(
                left: 99,
                top: 644,
                child: Container(
                  width: 6,
                  height: 6,
                  decoration: ShapeDecoration(
                    color: const Color(0xFF1E1E2D),
                    shape: OvalBorder(),
                  ),
                ),
              ),
              Positioned(
                left: 110,
                top: 644,
                child: Container(
                  width: 6,
                  height: 6,
                  decoration: ShapeDecoration(
                    color: const Color(0xFF1E1E2D),
                    shape: OvalBorder(),
                  ),
                ),
              ),
              Positioned(
                left: 121,
                top: 644,
                child: Container(
                  width: 6,
                  height: 6,
                  decoration: ShapeDecoration(
                    color: const Color(0xFF1E1E2D),
                    shape: OvalBorder(),
                  ),
                ),
              ),
              Positioned(
                left: 132,
                top: 644,
                child: Container(
                  width: 6,
                  height: 6,
                  decoration: ShapeDecoration(
                    color: const Color(0xFF1E1E2D),
                    shape: OvalBorder(),
                  ),
                ),
              ),
              Positioned(
                left: 330,
                top: 636,
                child: Container(
                  width: 22,
                  height: 22,
                  clipBehavior: Clip.antiAlias,
                  decoration: BoxDecoration(),
                  child: Stack(),
                ),
              ),
              Positioned(
                left: 17,
                top: 636,
                child: Container(
                  width: 22,
                  height: 22,
                  clipBehavior: Clip.antiAlias,
                  decoration: BoxDecoration(),
                  child: Stack(
                    children: [
                      Positioned(
                        left: 0,
                        top: 0,
                        child: Container(
                          width: 22,
                          height: 22,
                          decoration: BoxDecoration(border: Border.all(width: 1)),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Positioned(
                left: 17,
                top: 269,
                child: Text(
                  'Nombre completo',
                  style: TextStyle(
                    color: const Color(0xFFA2A2A7),
                    fontSize: 14,
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w400,
                    height: 1,
                  ),
                ),
              ),
              Positioned(
                left: 55,
                top: 303,
                child: Text(
                  'Persona persini',
                  style: TextStyle(
                    color: const Color(0xFF1E1E2D),
                    fontSize: 14,
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w400,
                    height: 1,
                  ),
                ),
              ),
              Positioned(
                left: 19.75,
                top: 304.58,
                child: Container(
                  width: 16.51,
                  height: 12.84,
                  decoration: ShapeDecoration(
                    shape: RoundedRectangleBorder(
                      side: BorderSide(
                        width: 1.30,
                        strokeAlign: BorderSide.strokeAlignCenter,
                        color: const Color(0xFFA2A2A7),
                      ),
                      borderRadius: BorderRadius.circular(3),
                    ),
                  ),
                ),
              ),
              Positioned(
                left: 60,
                top: 780,
                child: Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: '¿Ya tenés una cuenta? ',
                        style: TextStyle(
                          color: const Color(0xFFA2A2A7),
                          fontSize: 14,
                          fontFamily: 'Poppins',
                          fontWeight: FontWeight.w400,
                          height: 1,
                        ),
                      ),
                      TextSpan(
                        text: 'Iniciá sesión',
                        style: TextStyle(
                          color: const Color(0xFF0066FF),
                          fontSize: 14,
                          fontFamily: 'Poppins',
                          fontWeight: FontWeight.w500,
                          height: 1,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Positioned(
                left: 17,
                top: 196,
                child: Text(
                  'Crear una cuenta',
                  style: TextStyle(
                    color: const Color(0xFF1E1E2D),
                    fontSize: 32,
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w500,
                    height: 1,
                  ),
                ),
              ),
              Positioned(
                left: 0,
                top: 54,
                child: Container(
                  width: 360,
                  height: 120,
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage("assets/images/fondo4.jpg"),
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