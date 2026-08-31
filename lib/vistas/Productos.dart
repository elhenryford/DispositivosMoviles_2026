import 'package:flutter/material.dart';

class Productos extends StatelessWidget {
  const Productos({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      theme: ThemeData(
        scaffoldBackgroundColor: Colors.white,
        brightness: Brightness.light,
      ),

      home: Scaffold(
        backgroundColor: Colors.white,

        // ==========================================
        // PANTALLA
        // ==========================================

        body: const PantallaInicial(),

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
      ),
    );
  }
}

// ==========================================================
// PANTALLA PRINCIPAL
// ==========================================================

class PantallaInicial extends StatelessWidget {
  const PantallaInicial({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,

      color: Colors.white,

      child: ListView(
        padding: EdgeInsets.zero,

        children: [

          // ==================================================
          // HORA
          // ==================================================

          const Padding(
            padding: EdgeInsets.only(
              left: 24.89,
              top: 14.50,
            ),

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

          // ==================================================
          // ESPACIO
          // ==================================================

          const SizedBox(height: 35),

          // ==================================================
          // ENCABEZADO
          // ==================================================

          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 19,
            ),

            child: Column(
              children: [

                // ============================================
                // PRODUCTOS + CAMPANA
                // ============================================

                SizedBox(
                  height: 50,

                  child: Row(
                    children: [

                      // ======================================
                      // ICONO IZQUIERDO
                      // ======================================

                      SizedBox(
                        width: 45,

                        child: IconButton(
                          onPressed: () {
                            print('Icono cruz');
                          },

                          icon: Image.asset(
                            'assets/images/icon.jpg',
                            width: 27,
                            height: 27,
                          ),
                        ),
                      ),

                      // ======================================
                      // PRODUCTOS
                      // ======================================

                      const Expanded(
                        child: Text(
                          'Productos',

                          textAlign: TextAlign.center,

                          style: TextStyle(
                            color: Colors.black,

                            fontSize: 24,

                            fontFamily: 'Poppins',

                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),

                      // ======================================
                      // CAMPANA
                      // ======================================

                      SizedBox(
                        width: 45,

                        child: IconButton(
                          onPressed: () {
                            print('home');
                          },

                          icon: Image.asset(
                              'assets/images/icon3.jpg',
                              width: 27,
                              height: 27,
                            ),
                        ),
                      ),
                    ],
                  ),
                ),

                // ==================================================
                // ESPACIO
                // ==================================================

                const SizedBox(height: 15),

                // ==================================================
                // BUSCADOR + CARRITO
                // ==================================================

                Row(
                  children: [

                    // ============================================
                    // BARRA DE BUSQUEDA
                    // ============================================

                    Expanded(
                      child: Container(
                        height: 49,

                        decoration: ShapeDecoration(
                          color: const Color(0xFFF8FAFC),

                          shape: RoundedRectangleBorder(
                            side: const BorderSide(
                              width: 1,

                              color: Color(0xFFCBD5E1),
                            ),

                            borderRadius:
                                BorderRadius.circular(12),
                          ),
                        ),

                        child: const Row(
                          children: [

                            SizedBox(width: 10),

                            // LUPA
                            Icon(
                              Icons.search,

                              color: Color(0xFFAEAEAE),

                              size: 22,
                            ),

                            SizedBox(width: 10),

                            // TEXTO
                            Text(
                              'Buscar producto',

                              style: TextStyle(
                                color: Color(0xFFAEAEAE),

                                fontSize: 16,

                                fontFamily: 'Poppins',

                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    // ==========================================
                    // CARRITO
                    // ==========================================

                    SizedBox(
                      width: 45,

                      child: IconButton(
                        onPressed: () {
                          print('Carrito');
                        },

                        icon: Image.asset(
                          'assets/images/icon2.jpg',
                          width: 27,
                          height: 27,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // ==================================================
          // ESPACIO
          // ==================================================

          const SizedBox(height: 21),

          // ==================================================
          // PRODUCTO 1
          // ==================================================

          _producto(
            imagen: 'https://placehold.co/134x105',

            nombre: 'Paracetamol 500 mg',

            descripcion: '20 comprimidos',

            stock: 'Stock: 48 unidades',

            precio: '\$250',
          ),

          const SizedBox(height: 19),

          // ==================================================
          // PRODUCTO 2
          // ==================================================

          _producto(
            imagen: 'https://placehold.co/134x105',

            nombre: 'Protector solar FPS 50',

            descripcion: 'Crema 60 ml',

            stock: 'Stock: 32 unidades',

            precio: '\$450',
          ),

          const SizedBox(height: 19),

          // ==================================================
          // PRODUCTO 3
          // ==================================================

          _producto(
            imagen: 'https://placehold.co/134x105',

            nombre: 'Crema hidratante',

            descripcion: 'Piel sensible 250 ml',

            stock: 'Stock: 25 unidades',

            precio: '\$320',
          ),

          // ==================================================
          // ESPACIO FINAL
          // ==================================================

          const SizedBox(height: 30),
        ],
      ),
    );
  }

  // ==========================================================
  // TARJETA DE PRODUCTO
  // ==========================================================

  Widget _producto({
    required String imagen,

    required String nombre,

    required String descripcion,

    required String stock,

    required String precio,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 22,
      ),

      child: Container(
        width: double.infinity,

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

              spreadRadius: 0,
            ),
          ],
        ),

        child: Row(
          children: [

            // ==================================================
            // IMAGEN
            // ==================================================

            SizedBox(
              width: 120,

              height: 105,

              child: ClipRRect(
                borderRadius: BorderRadius.circular(10),

                child: Image.network(
                  imagen,

                  fit: BoxFit.contain,

                  errorBuilder: (
                    context,
                    error,
                    stackTrace,
                  ) {
                    return const Icon(
                      Icons.image,

                      size: 50,

                      color: Color(0xFFCBD5E1),
                    );
                  },
                ),
              ),
            ),

            // ==================================================
            // INFORMACION
            // ==================================================

            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(
                  left: 8,

                  top: 12,

                  right: 8,

                  bottom: 8,
                ),

                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,

                  children: [

                    // ========================================
                    // NOMBRE
                    // ========================================

                    Text(
                      nombre,

                      maxLines: 1,

                      overflow:
                          TextOverflow.ellipsis,

                      style: const TextStyle(
                        color: Color(0xFF0F172A),

                        fontSize: 13,

                        fontFamily: 'Poppins',

                        fontWeight:
                            FontWeight.w600,
                      ),
                    ),

                    const SizedBox(height: 3),

                    // ========================================
                    // DESCRIPCION
                    // ========================================

                    Text(
                      descripcion,

                      maxLines: 1,

                      overflow:
                          TextOverflow.ellipsis,

                      style: const TextStyle(
                        color: Color(0xFF64748B),

                        fontSize: 10,

                        fontFamily: 'Poppins',

                        fontWeight:
                            FontWeight.w600,
                      ),
                    ),

                    const SizedBox(height: 5),

                    // ========================================
                    // PRECIO
                    // ========================================

                    Text(
                      precio,

                      style: const TextStyle(
                        color: Color(0xFF00B100),

                        fontSize: 17,

                        fontFamily: 'Poppins',

                        fontWeight:
                            FontWeight.w700,
                      ),
                    ),

                    const SizedBox(height: 3),

                    // ========================================
                    // STOCK
                    // ========================================

                    Text(
                      stock,

                      maxLines: 1,

                      overflow:
                          TextOverflow.ellipsis,

                      style: const TextStyle(
                        color: Color(0xFF64748B),

                        fontSize: 10,

                        fontFamily: 'Poppins',

                        fontWeight:
                            FontWeight.w600,
                      ),
                    ),

                    const Spacer(),

                    // ========================================
                    // BOTONES VER / EDITAR
                    // ========================================

                    Row(
                      children: [

                        // ==================================
                        // VER
                        // ==================================

                        Expanded(
                          child: SizedBox(
                            height: 24,

                            child: OutlinedButton(
                              onPressed: () {
                                print(
                                  'Ver $nombre',
                                );
                              },

                              style:
                                  OutlinedButton.styleFrom(
                                padding:
                                    EdgeInsets.zero,

                                side:
                                    const BorderSide(
                                  width: 1.5,

                                  color:
                                      Color(0xFF0878F9),
                                ),

                                shape:
                                    RoundedRectangleBorder(
                                  borderRadius:
                                      BorderRadius
                                          .circular(8),
                                ),
                              ),

                              child: const Text(
                                'Ver',

                                style: TextStyle(
                                  color:
                                      Color(0xFF0878F9),

                                  fontSize: 11,

                                  fontFamily:
                                      'Poppins',

                                  fontWeight:
                                      FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(width: 5),

                        // ==================================
                        // EDITAR
                        // ==================================

                        Expanded(
                          child: SizedBox(
                            height: 24,

                            child: ElevatedButton(
                              onPressed: () {
                                print(
                                  'Editar $nombre',
                                );
                              },

                              style:
                                  ElevatedButton.styleFrom(
                                backgroundColor:
                                    const Color(
                                  0xFF0878F9,
                                ),

                                padding:
                                    EdgeInsets.zero,

                                elevation: 0,

                                shape:
                                    RoundedRectangleBorder(
                                  borderRadius:
                                      BorderRadius
                                          .circular(8),
                                ),
                              ),

                              child: const Text(
                                'Editar',

                                style: TextStyle(
                                  color:
                                      Colors.white,

                                  fontSize: 11,

                                  fontFamily:
                                      'Poppins',

                                  fontWeight:
                                      FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}