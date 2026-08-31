import 'package:flutter/material.dart';

class EditarProducto extends StatelessWidget {
  const EditarProducto({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF12202F),
      ),

      home: Scaffold(
        backgroundColor: Colors.white,

        // ==========================================
        // MENU INFERIOR
        // ==========================================

        bottomNavigationBar: BottomNavigationBar(
          currentIndex: 0,

          backgroundColor: Colors.white,

          selectedItemColor: const Color(0xFF0878F9),

          unselectedItemColor: const Color(0xFF64748B),

          type: BottomNavigationBarType.fixed,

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
              icon: Icon(Icons.home),
              label: 'Home',
            ),

            BottomNavigationBarItem(
              icon: Icon(Icons.add_box),
              label: 'Crear Producto',
            ),

            BottomNavigationBarItem(
              icon: Icon(Icons.logout),
              label: 'Cerrar Sesión',
            ),
          ],
        ),

        // ==========================================
        // PANTALLA
        // ==========================================

        body: const EditarProductoApp(),
      ),
    );
  }
}

class EditarProductoApp extends StatelessWidget {
  const EditarProductoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: EdgeInsets.zero,

        child: Container(
          width: double.infinity,

          color: Colors.white,

          child: Column(
            children: [

              // ==========================================
              // HORA
              // ==========================================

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
                      fontFamily: 'SF Pro Display',
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),

              // ==========================================
              // TITULO
              // ==========================================

              const SizedBox(height: 28),

              const Text(
                'Editar producto',

                textAlign: TextAlign.center,

                style: TextStyle(
                  color: Colors.black,
                  fontSize: 24,
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w600,
                ),
              ),

              const SizedBox(height: 25),

              // ==========================================
              // IMAGEN DEL PRODUCTO
              // ==========================================

              Container(
                width: 145,
                height: 109,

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

                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),

                  child: Image.network(
                    'https://placehold.co/134x105',

                    fit: BoxFit.contain,

                    errorBuilder: (context, error, stackTrace) {
                      return const Icon(
                        Icons.image,

                        size: 50,

                        color: Color(0xFFCBD5E1),
                      );
                    },
                  ),
                ),
              ),

              const SizedBox(height: 35),

              // ==========================================
              // NOMBRE DEL PRODUCTO
              // ==========================================

              _campo(
                titulo: 'Nombre del producto',
              ),

              const SizedBox(height: 25),

              // ==========================================
              // PRECIO
              // ==========================================

              _campo(
                titulo: 'Precio',
              ),

              const SizedBox(height: 25),

              // ==========================================
              // STOCK
              // ==========================================

              _campo(
                titulo: 'Stock',
              ),

              const SizedBox(height: 25),

              // ==========================================
              // DESCRIPCION
              // ==========================================

              _campoDescripcion(),

              const SizedBox(height: 20),

              // ==========================================
              // BOTONES
              // ==========================================

              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 40,
                ),

                child: Row(
                  children: [

                    // ======================================
                    // CANCELAR
                    // ======================================

                    Expanded(
                      child: SizedBox(
                        height: 40,

                        child: OutlinedButton(
                          onPressed: () {
                            print('Cancelar');
                          },

                          style: OutlinedButton.styleFrom(
                            side: const BorderSide(
                              width: 1.5,
                              color: Color(0xFF0878F9),
                            ),

                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),

                          child: const Text(
                            'Cancelar',

                            style: TextStyle(
                              color: Color(0xFF0878F9),
                              fontSize: 14,
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(width: 16),

                    // ======================================
                    // GUARDAR CAMBIOS
                    // ======================================

                    Expanded(
                      child: SizedBox(
                        height: 40,

                        child: ElevatedButton(
                          onPressed: () {
                            print('Guardar cambios');
                          },

                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF0878F9),

                            elevation: 0,

                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),

                          child: const Text(
                            'Guardar cambios',

                            textAlign: TextAlign.center,

                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 13,
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // ==========================================
              // ESPACIO FINAL
              // ==========================================

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  // ======================================================
  // CAMPO NORMAL
  // ======================================================

  static Widget _campo({
    required String titulo,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,

      children: [

        // TITULO DEL CAMPO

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
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w600,
            ),
          ),
        ),

        // CAJA DEL CAMPO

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

  // ======================================================
  // CAMPO DESCRIPCION
  // ======================================================

  static Widget _campoDescripcion() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,

      children: [

        // ================================================
        // TITULO DESCRIPCION
        // ================================================

        Padding(
          padding: const EdgeInsets.only(
            left: 40,
            bottom: 8,
          ),

          child: const Text(
            'Descripcion',

            style: TextStyle(
              color: Color(0xFFAEAEAE),
              fontSize: 16,
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w600,
            ),
          ),
        ),

        // ================================================
        // CAJA DESCRIPCION
        // ================================================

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