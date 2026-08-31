import 'package:flutter/material.dart';
import 'package:d_moviles/vistas/Carrito.dart';

class Tienda extends StatelessWidget {
  const Tienda({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color.fromARGB(255, 18, 32, 47),
      ),
      home: Scaffold(
        body: ListView(
          children: const [
            InicioTiendaV1(),
          ],
        ),
      ),
    );
  }
}

class InicioTiendaV1 extends StatelessWidget {
  const InicioTiendaV1({super.key});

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
                left: 8,
                top: 12,
                child: SizedBox(
                  width: 30,
                  height: 17,
                  child: Text(
                    '9:41',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Color(0xFF1E1E2D),
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),

              // =========================
              // BATERÍA
              // =========================
              Positioned(
                left: 326,
                top: 16,
                child: Container(
                  width: 18,
                  height: 8,
                  decoration: BoxDecoration(
                    color: const Color(0xFF1E1E2D),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),

              // =========================
              // LOGO
              // =========================
              Positioned(
                left: 12,
                top: 58,
                child: Image.asset(
                  'assets/images/icon.jpg',
                  width: 55,
                  height: 48,
                  fit: BoxFit.contain,
                ),
              ),

              // =========================
              // TITULO
              // =========================
              const Positioned(
                left: 79,
                top: 66,
                child: Text(
                  'Tienda',
                  style: TextStyle(
                    color: Color(0xFF0F172A),
                    fontSize: 28,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),

              // =========================
              // PRODUCTO 1
              // =========================
              Positioned(
                left: 22,
                top: 129,
                child: _producto(
                  context,
                  'Paracetamol 500 mg',
                  '20 comprimidos',
                  '\$250',
                ),
              ),

              // =========================
              // PRODUCTO 2
              // =========================
              Positioned(
                left: 192,
                top: 129,
                child: _producto(
                  context,
                  'Protector solar FPS 50',
                  '60 ml',
                  '\$450',
                ),
              ),

              // =========================
              // PRODUCTO 3
              // =========================
              Positioned(
                left: 22,
                top: 359,
                child: _producto(
                  context,
                  'Crema hidratante',
                  '100 g',
                  '\$390',
                ),
              ),

              // =========================
              // PRODUCTO 4
              // =========================
              Positioned(
                left: 192,
                top: 359,
                child: _producto(
                  context,
                  'Ibuprofeno 400 mg',
                  '20 comprimidos',
                  '\$320',
                ),
              ),

              // =========================
              // PRODUCTO 5
              // =========================
              Positioned(
                left: 22,
                top: 589,
                child: _producto(
                  context,
                  'Crema hidratante',
                  '100 g',
                  '\$390',
                ),
              ),

              // =========================
              // PRODUCTO 6
              // =========================
              Positioned(
                left: 192,
                top: 589,
                child: _producto(
                  context,
                  'Ibuprofeno 400 mg',
                  '20 comprimidos',
                  '\$320',
                ),
              ),

              // =========================
              // BARRA INFERIOR
              // =========================
              Positioned(
                left: 0,
                top: 740,
                child: Container(
                  width: 375,
                  height: 72,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    border: Border(
                      top: BorderSide(
                        color: Color(0xFFE2E8F0),
                        width: 1,
                      ),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      // =========================
                      // TIENDA
                      // =========================
                      const SizedBox(
                        width: 55,
                        child: Text(
                          'Tienda',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Color(0xFF0866F5),
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),

                      // =========================
                      // CARRITO INFERIOR
                      // ICONO DE FLUTTER
                      // =========================
                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const Carrito(),
                            ),
                          );
                        },
                        child: SizedBox(
                          width: 55,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(
                                Icons.shopping_cart_outlined,
                                size: 25,
                                color: Color(0xFF64748B),
                              ),
                              const SizedBox(height: 2),
                              const Text(
                                'Carrito',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: Color(0xFF64748B),
                                  fontSize: 10,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                      // =========================
                      // HISTORIAL
                      // =========================
                      const SizedBox(
                        width: 60,
                        child: Text(
                          'Historial',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Color(0xFF64748B),
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),

                      // =========================
                      // CERRAR SESIÓN
                      // =========================
                      SizedBox(
                        width: 65,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image.asset(
                              'assets/images/icon3.jpg',
                              width: 21,
                              height: 21,
                              fit: BoxFit.contain,
                            ),
                            const SizedBox(height: 2),
                            const Text(
                              'Cerrar Sesion',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: Color(0xFF64748B),
                                fontSize: 10,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // =====================================================
  // PRODUCTO
  // =====================================================

  static Widget _producto(
    BuildContext context,
    String nombre,
    String descripcion,
    String precio,
  ) {
    return Container(
      width: 158,
      height: 220,
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(
          color: const Color(0xFFE2E8F0),
          width: 1,
        ),
        borderRadius: BorderRadius.circular(14),
        boxShadow: const [
          BoxShadow(
            color: Color(0x14000000),
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Stack(
        children: [
          // =========================
          // IMAGEN DEL PRODUCTO
          // =========================
          Positioned(
            left: 12,
            top: 14,
            child: Image.asset(
              'assets/images/fondo.jpg',
              width: 134,
              height: 105,
              fit: BoxFit.contain,
            ),
          ),

          // =========================
          // NOMBRE
          // =========================
          Positioned(
            left: 13,
            top: 126,
            child: SizedBox(
              width: 135,
              child: Text(
                nombre,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: Color(0xFF0F172A),
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),

          // =========================
          // DESCRIPCIÓN
          // =========================
          Positioned(
            left: 13,
            top: 140,
            child: Text(
              descripcion,
              style: const TextStyle(
                color: Color(0xFF64748B),
                fontSize: 11,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),

          // =========================
          // DISPONIBLE
          // =========================
          const Positioned(
            left: 13,
            top: 166,
            child: Text(
              '● Disponible',
              style: TextStyle(
                color: Color(0xFF16A34A),
                fontSize: 11,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),

          // =========================
          // PRECIO
          // =========================
          Positioned(
            left: 13,
            top: 193,
            child: Text(
              precio,
              style: const TextStyle(
                color: Color(0xFF0866F5),
                fontSize: 18,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),

          // =========================
          // CARRITO DEL PRODUCTO
          // ESTE SIGUE SIENDO icon4.jpg
          // =========================
          Positioned(
            left: 114,
            top: 183,
            child: GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const Carrito(),
                  ),
                );
              },
              child: Image.asset(
                'assets/images/icon4.jpg',
                width: 32,
                height: 32,
                fit: BoxFit.contain,
              ),
            ),
          ),
        ],
      ),
    );
  }
}