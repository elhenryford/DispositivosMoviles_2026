import 'package:flutter/material.dart';

class CrearProducto extends StatelessWidget {
  const CrearProducto({super.key});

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
          currentIndex: 1,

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

        body: const CrearProductoApp(),
      ),
    );
  }
}

// =========================================================
// PANTALLA CREAR PRODUCTO
// =========================================================

class CrearProductoApp extends StatelessWidget {
  const CrearProductoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        child: Container(
          width: double.infinity,
          color: Colors.white,

          child: Column(
            children: [

              // =================================================
              // HORA
              // =================================================

              const Align(
                alignment: Alignment.centerLeft,

                child: Padding(
                  padding: EdgeInsets.only(
                    left: 25,
                    top: 10,
                  ),

                  child: Text(
                    '9:41',

                    style: TextStyle(
                      color: Color(0xFF1E1E2D),
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),

              // =================================================
              // TITULO
              // =================================================

              const SizedBox(height: 28),

              const Text(
                'Crear producto',

                textAlign: TextAlign.center,

                style: TextStyle(
                  color: Colors.black,
                  fontSize: 24,
                  fontWeight: FontWeight.w600,
                ),
              ),

              const SizedBox(height: 25),

              // =================================================
              // SUBIR IMAGEN
              // =================================================

              const Text(
                'Subir imagen del producto',

                style: TextStyle(
                  color: Color(0xFF5B5B5B),
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),

              const SizedBox(height: 10),

              Container(
                width: 253,
                height: 139,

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

                child: Center(
                  child: IconButton(
                    onPressed: () {
                      print('Subir imagen');
                    },

                    icon: const Icon(
                      Icons.add_photo_alternate_outlined,
                      size: 48,
                      color: Color(0xFF0878F9),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 30),

              // =================================================
              // NOMBRE
              // =================================================

              _campo(
                titulo: 'Nombre del producto',
              ),

              const SizedBox(height: 25),

              // =================================================
              // PRECIO
              // =================================================

              _campo(
                titulo: 'Precio',
              ),

              const SizedBox(height: 25),

              // =================================================
              // STOCK
              // =================================================

              _campo(
                titulo: 'Stock',
              ),

              const SizedBox(height: 25),

              // =================================================
              // DESCRIPCION
              // =================================================

              _campoDescripcion(),

              const SizedBox(height: 25),

              // =================================================
              // BOTON CREAR PRODUCTO
              // =================================================

              SizedBox(
                width: 250,
                height: 40,

                child: ElevatedButton(
                  onPressed: () {
                    print('Crear producto');
                  },

                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF0878F9),

                    foregroundColor: Colors.white,

                    elevation: 0,

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),

                  child: const Text(
                    'Crear producto',

                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),

              // =================================================
              // ESPACIO PARA QUE EL BOTON NO QUEDE TAPADO
              // =================================================

              const SizedBox(height: 50),
            ],
          ),
        ),
      ),
    );
  }

  // =========================================================
  // CAMPO NORMAL
  // =========================================================

  static Widget _campo({
    required String titulo,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,

      children: [

        Padding(
          padding: const EdgeInsets.only(
            left: 40,
            bottom: 8,
          ),

          child: Text(
            titulo,

            style: const TextStyle(
              color: Color(0xFFAEAEAE),
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),

        Container(
          width: 296,
          height: 49,

          decoration: ShapeDecoration(
            color: const Color(0xFFF8FAFC),

            shape: RoundedRectangleBorder(
              side: const BorderSide(
                width: 1,
                color: Color(0xFFCBD5E1),
              ),

              borderRadius: BorderRadius.circular(12),
            ),
          ),

          child: const TextField(
            decoration: InputDecoration(
              border: InputBorder.none,

              contentPadding: EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 10,
              ),
            ),
          ),
        ),
      ],
    );
  }

  // =========================================================
  // DESCRIPCION
  // =========================================================

  static Widget _campoDescripcion() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,

      children: [

        const Padding(
          padding: EdgeInsets.only(
            left: 40,
            bottom: 8,
          ),

          child: Text(
            'Descripcion',

            style: TextStyle(
              color: Color(0xFFAEAEAE),
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),

        Container(
          width: 296,
          height: 123,

          decoration: ShapeDecoration(
            color: const Color(0xFFF8FAFC),

            shape: RoundedRectangleBorder(
              side: const BorderSide(
                width: 1,
                color: Color(0xFFCBD5E1),
              ),

              borderRadius: BorderRadius.circular(12),
            ),
          ),

          child: const TextField(
            maxLines: 5,

            decoration: InputDecoration(
              border: InputBorder.none,

              contentPadding: EdgeInsets.all(12),
            ),
          ),
        ),
      ],
    );
  }
}