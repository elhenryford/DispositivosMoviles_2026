import 'package:flutter/material.dart';

class HistoricoDCompras extends StatelessWidget {
  const HistoricoDCompras({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      theme: ThemeData(
        brightness: Brightness.light,
        scaffoldBackgroundColor: Colors.white,
        fontFamily: 'Poppins',
      ),

      home: Scaffold(
        backgroundColor: Colors.white,

        // =================================================
        // MENU INFERIOR
        // =================================================

        bottomNavigationBar: BottomNavigationBar(
          currentIndex: 0,

          backgroundColor: Colors.white,

          selectedItemColor: const Color(0xFF0878F9),

          unselectedItemColor: const Color(0xFF64748B),

          type: BottomNavigationBarType.fixed,

          elevation: 8,

          onTap: (index) {
            if (index == 0) {
              print('Home');
            }

            if (index == 1) {
              print('Crear Producto');
            }

            if (index == 2) {
              print('Cerrar Sesión');
            }
          },

          items: const [
            BottomNavigationBarItem(
              icon: Icon(
                Icons.home,
                size: 24,
              ),
              label: 'Home',
            ),

            BottomNavigationBarItem(
              icon: Icon(
                Icons.add_box,
                size: 24,
              ),
              label: 'Crear Producto',
            ),

            BottomNavigationBarItem(
              icon: Icon(
                Icons.logout,
                size: 24,
              ),
              label: 'Cerrar Sesión',
            ),
          ],
        ),

        // =================================================
        // PANTALLA
        // =================================================

        body: const HistorialDeCompras(),
      ),
    );
  }
}

// =========================================================
// HISTORIAL DE COMPRAS
// =========================================================

class HistorialDeCompras extends StatelessWidget {
  const HistorialDeCompras({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        child: Container(
          width: double.infinity,
          color: Colors.white,

          child: Column(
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

                    // =================================================
                    // HORA
                    // =================================================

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
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),

                    // =================================================
                    // ICONO SUPERIOR DERECHO
                    // =================================================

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

                    // =================================================
                    // ICONO / BOTON ATRAS
                    // =================================================

                    Positioned(
                      left: 25,
                      top: 55,

                      child: Container(
                        width: 27,
                        height: 50,

                        decoration: const BoxDecoration(),

                        child: const Icon(
                          Icons.arrow_back,
                          color: Colors.black,
                          size: 24,
                        ),
                      ),
                    ),

                    // =================================================
                    // TITULO
                    // =================================================

                    const Positioned(
                      left: 79,
                      top: 68,

                      child: Text(
                        'Historico de compras',

                        textAlign: TextAlign.center,

                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 24,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),

                    // =================================================
                    // TARJETA PRODUCTO
                    // =================================================

                    Positioned(
                      left: 22,
                      top: 128,

                      child: Container(
                        width: 332,
                        height: 130,

                        decoration: ShapeDecoration(
                          color: Colors.white,

                          shape: RoundedRectangleBorder(
                            side: const BorderSide(
                              width: 1,
                              color: Color(0xFFE2E8F0),
                            ),

                            borderRadius: BorderRadius.circular(14),
                          ),

                          shadows: const [
                            BoxShadow(
                              color: Color(0x14000000),
                              blurRadius: 8,
                              offset: Offset(0, 2),
                            ),
                          ],
                        ),
                      ),
                    ),

                    // =================================================
                    // IMAGEN PRODUCTO
                    // =================================================

                    Positioned(
                      left: 21,
                      top: 128,

                      child: Container(
                        width: 134,
                        height: 105,

                        decoration: ShapeDecoration(
                          image: const DecorationImage(
                            image: NetworkImage(
                              "https://placehold.co/134x105",
                            ),
                            fit: BoxFit.contain,
                          ),

                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ),
                    ),

                    // =================================================
                    // NOMBRE
                    // =================================================

                    const Positioned(
                      left: 165,
                      top: 142,

                      child: Text(
                        'Paracetamol 500 mg',

                        style: TextStyle(
                          color: Color(0xFF0F172A),
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),

                    // =================================================
                    // DESCRIPCION
                    // =================================================

                    const Positioned(
                      left: 163,
                      top: 159,

                      child: SizedBox(
                        width: 109,
                        height: 20,

                        child: Text(
                          '20 comprimidos',

                          style: TextStyle(
                            color: Color(0xFF64748B),
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),

                    // =================================================
                    // STOCK
                    // =================================================

                    const Positioned(
                      left: 163,
                      top: 201,

                      child: SizedBox(
                        width: 109,
                        height: 20,

                        child: Text(
                          'Stock: 48 unidades',

                          style: TextStyle(
                            color: Color(0xFF64748B),
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),

                    // =================================================
                    // PRECIO
                    // =================================================

                    const Positioned(
                      left: 165,
                      top: 184,

                      child: Text(
                        '\$250',

                        style: TextStyle(
                          color: Color(0xFF00B100),
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),

                    // =================================================
                    // BOTON EDITAR
                    // =================================================

                    Positioned(
                      left: 257,
                      top: 223,

                      child: Container(
                        width: 80,
                        height: 24,

                        decoration: ShapeDecoration(
                          color: const Color(0xFF0878F9),

                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),

                        child: const Center(
                          child: Text(
                            'Editar',

                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ),

                    // =================================================
                    // BOTON VER
                    // =================================================

                    Positioned(
                      left: 165,
                      top: 223,

                      child: Container(
                        width: 80,
                        height: 24,

                        decoration: ShapeDecoration(
                          color: Colors.white,

                          shape: RoundedRectangleBorder(
                            side: const BorderSide(
                              width: 1.5,
                              color: Color(0xFF0878F9),
                            ),

                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),

                        child: const Center(
                          child: Text(
                            'Ver',

                            style: TextStyle(
                              color: Color(0xFF0878F9),
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ),

                    // =================================================
                    // TITULO COMPRAS
                    // =================================================

                    const Positioned(
                      left: 27,
                      top: 294,

                      child: Text(
                        'Compras realizadas',

                        style: TextStyle(
                          color: Color(0xFF0F172A),
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),

                    // =================================================
                    // ENCABEZADOS
                    // =================================================

                    const Positioned(
                      left: 27,
                      top: 317,

                      child: Text(
                        'Fecha',

                        style: TextStyle(
                          color: Color(0xFF0F172A),
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),

                    const Positioned(
                      left: 117,
                      top: 317,

                      child: Text(
                        'Cantidad',

                        style: TextStyle(
                          color: Color(0xFF0F172A),
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),

                    const Positioned(
                      left: 232,
                      top: 318,

                      child: Text(
                        'Cliente',

                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),

                    // =================================================
                    // COMPRA 1
                    // =================================================

                    const Positioned(
                      left: 27,
                      top: 353,

                      child: Text(
                        '10/05/2026       50       Farmacia Central',

                        style: TextStyle(
                          color: Color(0xFF939393),
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),

                    // =================================================
                    // COMPRA 2
                    // =================================================

                    const Positioned(
                      left: 27,
                      top: 390,

                      child: Text(
                        '36/04/2026       30       Farmacia Del Sol',

                        style: TextStyle(
                          color: Color(0xFF939393),
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),

                    // =================================================
                    // COMPRA 3
                    // =================================================

                    const Positioned(
                      left: 26,
                      top: 432,

                      child: Text(
                        '06/08/2026      100       Farmacia Central',

                        style: TextStyle(
                          color: Color(0xFF939393),
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // =================================================
              // ESPACIO FINAL
              // =================================================

              const SizedBox(
                height: 20,
              ),
            ],
          ),
        ),
      ),
    );
  }
}