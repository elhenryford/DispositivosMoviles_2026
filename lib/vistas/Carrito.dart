import 'package:flutter/material.dart';

class Carrito extends StatelessWidget {
  const Carrito({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Poppins',
        scaffoldBackgroundColor: const Color(0xFFF5F7FA),
      ),
      home: const CarritoV2(),
    );
  }
}

class CarritoV2 extends StatefulWidget {
  const CarritoV2({super.key});

  @override
  State<CarritoV2> createState() => _CarritoV2State();
}

class _CarritoV2State extends State<CarritoV2> {
  int cantidad1 = 1;
  int cantidad2 = 1;
  int cantidad3 = 1;

  final double precio1 = 320;
  final double precio2 = 180;
  final double precio3 = 243;

  int get cantidadTotal {
    return cantidad1 + cantidad2 + cantidad3;
  }

  double get subtotal {
    return (cantidad1 * precio1) +
        (cantidad2 * precio2) +
        (cantidad3 * precio3);
  }

  void aumentarProducto(int producto) {
    setState(() {
      if (producto == 1) {
        cantidad1++;
      } else if (producto == 2) {
        cantidad2++;
      } else if (producto == 3) {
        cantidad3++;
      }
    });
  }

  void disminuirProducto(int producto) {
    setState(() {
      if (producto == 1 && cantidad1 > 0) {
        cantidad1--;
      } else if (producto == 2 && cantidad2 > 0) {
        cantidad2--;
      } else if (producto == 3 && cantidad3 > 0) {
        cantidad3--;
      }
    });
  }
  void pagar() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Compra realizada por \$${subtotal.toStringAsFixed(0)}',
        ),
        backgroundColor: const Color(0xFF0878F9),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      resizeToAvoidBottomInset: false,
      body: Center(
          child: SizedBox(
            width: 375,
            height: 812,
            child: Stack(
              children: [
                // ============================================================
                // LOGO
                // ============================================================

                Positioned(
                  left: 22,
                  top: 10,
                  child: Container(
                    width: 55,
                    height: 48,
                    decoration: BoxDecoration(
                      color: const Color(0xFFEAF2FF),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(
                      Icons.local_pharmacy,
                      color: Color(0xFF0866F5),
                      size: 30,
                    ),
                  ),
                ),

                // ============================================================
                // TITULO
                // ============================================================

                const Positioned(
                  left: 77,
                  top: 25,
                  child: Text(
                    'Carrito',
                    style: TextStyle(
                      color: Color(0xFF1E1E2D),
                      fontSize: 28,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),

                // ============================================================
                // CANTIDAD DE PRODUCTOS
                // ============================================================

                Positioned(
                  left: 22,
                  top: 85,
                  child: Text(
                    '$cantidadTotal Productos en el carrito',
                    style: const TextStyle(
                      color: Colors.black,
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),

                // ============================================================
                // PRODUCTO 1
                // ============================================================

                Positioned(
                  left: 20,
                  top: 110,
                  child: ProductoCarrito(
                    nombre: 'Ibuprofeno 400 mg',
                    descripcion: 'Analgésico y antiinflamatorio',
                    detalle: 'Caja x 20 comprimidos',
                    precio: precio1,
                    cantidad: cantidad1,
                    imagen:
                        'https://images.unsplash.com/photo-1584308666744-24d5c474f2ae?w=200',
                    onMas: () => aumentarProducto(1),
                    onMenos: () => disminuirProducto(1),
                  ),
                ),

                // ============================================================
                // PRODUCTO 2
                // ============================================================

                Positioned(
                  left: 20,
                  top: 239,
                  child: ProductoCarrito(
                    nombre: 'Paracetamol 500 mg',
                    descripcion: 'Analgésico y antipirético',
                    detalle: 'Caja x 20 comprimidos',
                    precio: precio2,
                    cantidad: cantidad2,
                    imagen:
                        'https://images.unsplash.com/photo-1550572017-edd951b55104?w=200',
                    onMas: () => aumentarProducto(2),
                    onMenos: () => disminuirProducto(2),
                  ),
                ),

                // ============================================================
                // PRODUCTO 3
                // ============================================================

                Positioned(
                  left: 20,
                  top: 368,
                  child: ProductoCarrito(
                    nombre: 'Vitamina C',
                    descripcion: 'Suplemento vitamínico',
                    detalle: 'Caja x 30 comprimidos',
                    precio: precio3,
                    cantidad: cantidad3,
                    imagen:
                        'https://images.unsplash.com/photo-1607619056574-7b8d3ee536b2?w=200',
                    onMas: () => aumentarProducto(3),
                    onMenos: () => disminuirProducto(3),
                  ),
                ),

                // ============================================================
                // RESUMEN
                // ============================================================

                Positioned(
                  left: 20,
                  top: 505,
                  child: Container(
                    width: 335,
                    height: 128,
                    padding: const EdgeInsets.all(13),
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
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Resumen de compra',
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),

                        const SizedBox(height: 12),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'Subtotal',
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 14,
                              ),
                            ),
                            Text(
                              '\$${subtotal.toStringAsFixed(0)}',
                              style: const TextStyle(
                                color: Colors.black,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 7),

                        const Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Envío',
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 14,
                              ),
                            ),
                            Text(
                              'Gratis',
                              style: TextStyle(
                                color: Color(0xFF00A846),
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 8),

                        Container(
                          width: double.infinity,
                          height: 1,
                          color: const Color(0xFFDDE3EB),
                        ),

                        const SizedBox(height: 7),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'Total:',
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            Text(
                              '\$${subtotal.toStringAsFixed(0)}',
                              style: const TextStyle(
                                color: Colors.black,
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),

                // ============================================================
                // BOTON PAGAR
                // ============================================================

                Positioned(
                  left: 27,
                  top: 650,
                  child: SizedBox(
                    width: 320,
                    height: 48,
                    child: ElevatedButton.icon(
                      onPressed: pagar,
                      icon: const Icon(
                        Icons.shopping_cart_checkout,
                        color: Colors.white,
                        size: 22,
                      ),
                      label: const Text(
                        'Pagar',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF0878F9),
                        foregroundColor: Colors.white,
                        elevation: 2,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                    ),
                  ),
                ),

                // ============================================================
                // BARRA INFERIOR
                // ============================================================

                Positioned(
                  left: 0,
                  top: 713,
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
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _itemMenu(
                          icon: Icons.storefront,
                          texto: 'Tienda',
                          activo: false,
                        ),
                        _itemMenu(
                          icon: Icons.shopping_cart,
                          texto: 'Carrito',
                          activo: true,
                        ),
                        _itemMenu(
                          icon: Icons.history,
                          texto: 'Historial',
                          activo: false,
                        ),
                        _itemMenu(
                          icon: Icons.logout,
                          texto: 'Cerrar Sesion',
                          activo: false,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
    );
  }

  Widget _itemMenu({
    required IconData icon,
    required String texto,
    required bool activo,
  }) {
    return InkWell(
      onTap: () {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(texto),
            duration: const Duration(milliseconds: 700),
          ),
        );
      },
      child: SizedBox(
        width: 75,
        height: 65,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 23,
              color: activo
                  ? const Color(0xFF0866F5)
                  : const Color(0xFF64748B),
            ),
            const SizedBox(height: 3),
            Text(
              texto,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: activo
                    ? const Color(0xFF0866F5)
                    : const Color(0xFF64748B),
                fontSize: 10,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================================================
// WIDGET PRODUCTO
// ============================================================================

class ProductoCarrito extends StatelessWidget {
  final String nombre;
  final String descripcion;
  final String detalle;
  final double precio;
  final int cantidad;
  final String imagen;
  final VoidCallback onMas;
  final VoidCallback onMenos;

  const ProductoCarrito({
    super.key,
    required this.nombre,
    required this.descripcion,
    required this.detalle,
    required this.precio,
    required this.cantidad,
    required this.imagen,
    required this.onMas,
    required this.onMenos,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 335,
      height: 117,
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
      child: Stack(
        children: [
          // ================================================================
          // IMAGEN
          // ================================================================

          Positioned(
            left: 10,
            top: 13,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.network(
                imagen,
                width: 105,
                height: 93,
                fit: BoxFit.cover,
                loadingBuilder: (context, child, loadingProgress) {
                  if (loadingProgress == null) {
                    return child;
                  }

                  return Container(
                    width: 105,
                    height: 93,
                    color: const Color(0xFFF1F5F9),
                    child: const Center(
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Color(0xFF0866F5),
                      ),
                    ),
                  );
                },
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    width: 105,
                    height: 93,
                    color: const Color(0xFFF1F5F9),
                    child: const Icon(
                      Icons.image_not_supported,
                      color: Color(0xFF94A3B8),
                      size: 35,
                    ),
                  );
                },
              ),
            ),
          ),

          // ================================================================
          // NOMBRE
          // ================================================================

          Positioned(
            left: 121,
            top: 14,
            child: SizedBox(
              width: 195,
              child: Text(
                nombre,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: Color(0xFF0F172A),
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),

          // ================================================================
          // DESCRIPCION
          // ================================================================

          Positioned(
            left: 121,
            top: 38,
            child: Text(
              descripcion,
              style: const TextStyle(
                color: Color(0xFF64748B),
                fontSize: 12,
              ),
            ),
          ),

          // ================================================================
          // DETALLE
          // ================================================================

          Positioned(
            left: 121,
            top: 58,
            child: Text(
              detalle,
              style: const TextStyle(
                color: Color(0xFF64748B),
                fontSize: 12,
              ),
            ),
          ),

          // ================================================================
          // PRECIO
          // ================================================================

          Positioned(
            left: 121,
            top: 84,
            child: Text(
              '\$${precio.toStringAsFixed(0)}',
              style: const TextStyle(
                color: Color(0xFF0866F5),
                fontSize: 18,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),

          // ================================================================
          // CONTROL DE CANTIDAD
          // ================================================================

          Positioned(
            left: 172,
            top: 77,
            child: Container(
              width: 112,
              height: 30,
              decoration: ShapeDecoration(
                shape: RoundedRectangleBorder(
                  side: const BorderSide(
                    width: 1,
                    color: Color(0xFF0866F5),
                  ),
                  borderRadius: BorderRadius.circular(5),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  // --------------------------------------------------------
                  // MENOS
                  // --------------------------------------------------------

                  InkWell(
                    onTap: onMenos,
                    borderRadius: BorderRadius.circular(20),
                    child: const SizedBox(
                      width: 30,
                      height: 30,
                      child: Center(
                        child: Text(
                          '-',
                          style: TextStyle(
                            color: Color(0xFF0866F5),
                            fontSize: 22,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                  ),

                  // --------------------------------------------------------
                  // CANTIDAD
                  // --------------------------------------------------------

                  Text(
                    '$cantidad',
                    style: const TextStyle(
                      color: Color(0xFF0F172A),
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                    ),
                  ),

                  // --------------------------------------------------------
                  // MAS
                  // --------------------------------------------------------

                  InkWell(
                    onTap: onMas,
                    borderRadius: BorderRadius.circular(20),
                    child: const SizedBox(
                      width: 30,
                      height: 30,
                      child: Center(
                        child: Text(
                          '+',
                          style: TextStyle(
                            color: Color(0xFF0866F5),
                            fontSize: 22,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // ================================================================
          // PAPELERA
          // ================================================================

          Positioned(
            left: 298,
            top: 82,
            child: InkWell(
              onTap: () {},
              borderRadius: BorderRadius.circular(20),
              child: const SizedBox(
                width: 25,
                height: 25,
                child: Icon(
                  Icons.delete_outline,
                  color: Color(0xFF64748B),
                  size: 20,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}