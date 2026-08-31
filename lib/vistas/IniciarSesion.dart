import 'package:flutter/material.dart';
import 'package:d_moviles/vistas/CrearUnaCuenta.dart';

class IniciarSesion extends StatelessWidget {
  const IniciarSesion({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color.fromARGB(255, 18, 32, 47),
      ),
      home: Scaffold(
        body: ListView(
          children: [
            Login(),
          ],
        ),
      ),
    );
  }
}

class Login extends StatelessWidget {
  const Login({super.key});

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
              // BOTÓN INICIAR SESIÓN
              // =========================
              Positioned(
                left: 20,
                top: 456,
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
                      'Iniciar sesión',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                        fontFamily: 'Inter',
                        fontWeight: FontWeight.w700,
                        height: 1.71,
                      ),
                    ),
                  ),
                ),
              ),

              // =========================
              // CONTRASEÑA
              // =========================
              const Positioned(
                left: 20,
                top: 353,
                child: Text(
                  'Contraseña',
                  style: TextStyle(
                    color: Color(0xFFA2A2A7),
                    fontSize: 14,
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w400,
                    height: 1,
                  ),
                ),
              ),

              // =========================
              // PUNTOS CONTRASEÑA
              // =========================
              Positioned(
                left: 58,
                top: 392,
                child: Container(
                  width: 6,
                  height: 6,
                  decoration: const ShapeDecoration(
                    color: Color(0xFF1E1E2D),
                    shape: OvalBorder(),
                  ),
                ),
              ),

              Positioned(
                left: 69,
                top: 392,
                child: Container(
                  width: 6,
                  height: 6,
                  decoration: const ShapeDecoration(
                    color: Color(0xFF1E1E2D),
                    shape: OvalBorder(),
                  ),
                ),
              ),

              Positioned(
                left: 80,
                top: 392,
                child: Container(
                  width: 6,
                  height: 6,
                  decoration: const ShapeDecoration(
                    color: Color(0xFF1E1E2D),
                    shape: OvalBorder(),
                  ),
                ),
              ),

              Positioned(
                left: 91,
                top: 392,
                child: Container(
                  width: 6,
                  height: 6,
                  decoration: const ShapeDecoration(
                    color: Color(0xFF1E1E2D),
                    shape: OvalBorder(),
                  ),
                ),
              ),

              Positioned(
                left: 102,
                top: 392,
                child: Container(
                  width: 6,
                  height: 6,
                  decoration: const ShapeDecoration(
                    color: Color(0xFF1E1E2D),
                    shape: OvalBorder(),
                  ),
                ),
              ),

              Positioned(
                left: 113,
                top: 392,
                child: Container(
                  width: 6,
                  height: 6,
                  decoration: const ShapeDecoration(
                    color: Color(0xFF1E1E2D),
                    shape: OvalBorder(),
                  ),
                ),
              ),

              Positioned(
                left: 124,
                top: 392,
                child: Container(
                  width: 6,
                  height: 6,
                  decoration: const ShapeDecoration(
                    color: Color(0xFF1E1E2D),
                    shape: OvalBorder(),
                  ),
                ),
              ),

              Positioned(
                left: 135,
                top: 392,
                child: Container(
                  width: 6,
                  height: 6,
                  decoration: const ShapeDecoration(
                    color: Color(0xFF1E1E2D),
                    shape: OvalBorder(),
                  ),
                ),
              ),

              // =========================
              // ICONO DERECHA
              // =========================
              Positioned(
                left: 333,
                top: 384,
                child: Container(
                  width: 22,
                  height: 22,
                  clipBehavior: Clip.antiAlias,
                  decoration: const BoxDecoration(),
                ),
              ),

              // =========================
              // CHECKBOX
              // =========================
              Positioned(
                left: 20,
                top: 384,
                child: Container(
                  width: 22,
                  height: 22,
                  clipBehavior: Clip.antiAlias,
                  decoration: const BoxDecoration(),
                  child: Stack(
                    children: [
                      Positioned(
                        left: 0,
                        top: 0,
                        child: Container(
                          width: 22,
                          height: 22,
                          decoration: BoxDecoration(
                            border: Border.all(width: 1),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // =========================
              // EMAIL
              // =========================
              const Positioned(
                left: 20,
                top: 269,
                child: SizedBox(
                  width: 99,
                  height: 16,
                  child: Text(
                    'Email',
                    style: TextStyle(
                      color: Color(0xFFA2A2A7),
                      fontSize: 14,
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w400,
                      height: 1,
                    ),
                  ),
                ),
              ),

              const Positioned(
                left: 58,
                top: 303,
                child: Text(
                  'persona@gmai.com',
                  style: TextStyle(
                    color: Color(0xFF1E1E2D),
                    fontSize: 14,
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w400,
                    height: 1,
                  ),
                ),
              ),

              // =========================
              // ICONO EMAIL
              // =========================
              Positioned(
                left: 20,
                top: 300,
                child: Container(
                  width: 22,
                  height: 22,
                  clipBehavior: Clip.antiAlias,
                  decoration: const BoxDecoration(),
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
                              side: const BorderSide(
                                width: 1.30,
                                strokeAlign: BorderSide.strokeAlignCenter,
                                color: Color(0xFFA2A2A7),
                              ),
                              borderRadius: BorderRadius.all(
                                Radius.circular(3),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // =========================
              // REGISTRATE
              // =========================
              Positioned(
                left: 66,
                top: 710,
                child: Text.rich(
                  TextSpan(
                    children: [
                      const TextSpan(
                        text: '¿No tenés una cuenta?.',
                        style: TextStyle(
                          color: Color(0xFFA2A2A7),
                          fontSize: 14,
                          fontFamily: 'Poppins',
                          fontWeight: FontWeight.w400,
                          height: 1,
                        ),
                      ),
                      const TextSpan(
                        text: ' ',
                        style: TextStyle(
                          color: Color(0xFFA2A2A7),
                          fontSize: 14,
                          fontFamily: 'Poppins',
                          fontWeight: FontWeight.w500,
                          height: 1,
                        ),
                      ),

                      // =========================
                      // BOTÓN REGISTRATE
                      // =========================
                      WidgetSpan(
                        child: GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    const CrearUnaCuenta(),
                              ),
                            );
                          },
                          child: const Text(
                            'Registrate',
                            style: TextStyle(
                              color: Color(0xFF0066FF),
                              fontSize: 14,
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.w500,
                              height: 1,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // =========================
              // TÍTULO
              // =========================
              const Positioned(
                left: 20,
                top: 196,
                child: Text(
                  'Iniciar sesión',
                  style: TextStyle(
                    color: Color(0xFF1E1E2D),
                    fontSize: 32,
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w500,
                    height: 1,
                  ),
                ),
              ),

              // =========================
              // IMAGEN
              // =========================
              Positioned(
                left: 0,
                top: 54,
                child: Container(
                  width: 359,
                  height: 120,
                  decoration: const BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage(
                        "assets/images/fondo4.jpg",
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