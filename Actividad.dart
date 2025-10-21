import 'dart:io';

void main() {
  final producto = Producto(12, "Arroz", "Granos", 2500, 10);
  producto.info();
  
  final carrito = CarritoCompra();
  carrito.agregar(producto);
  carrito.mostrarFactura();
}

class Producto {
  int codigo;
  String nombre;
  String categoria;
  int precio;
  int cantidad;

  Producto(this.codigo, this.nombre, this.categoria, this.precio, this.cantidad);

  void info() {
    print("====Información sobre el producto====\nCodigo:$codigo\nNombre:$nombre\nCategoria:$categoria\nPrecio:$precio\nCantidad:$cantidad");
  }
}

class ItemCarrito {
  Producto producto;
  int cantidadComprada;
  int subtotal;

  ItemCarrito(this.producto, this.cantidadComprada, this.subtotal);
}

class CarritoCompra {
  List<ItemCarrito> carrito = [];
  int total = 0;

  void agregar(Producto producto) {
    print("¿Cuántos productos '${producto.nombre}' desea agregar al carrito?");
    int cantidadR = int.parse(stdin.readLineSync()!);

    if (cantidadR >= 1 && cantidadR <= producto.cantidad) {
      int subtotal = cantidadR * producto.precio;
      
      carrito.add(ItemCarrito(producto, cantidadR, subtotal));
      
      total += subtotal;
      
      producto.cantidad -= cantidadR;
      
      print("✅ Se agregaron $cantidadR unidades de ${producto.nombre} al carrito");
      print("Subtotal: \$$subtotal");
    } else if (cantidadR > producto.cantidad) {
      print("❌ No hay suficiente stock. Stock disponible: ${producto.cantidad}");
    } else {
      print("❌ Cantidad inválida");
    }
  }

  void mostrarFactura() {
    if (carrito.isEmpty) {
      print("🛒 El carrito está vacío");
      return;
    }

    print("\n" + "=" * 50);
    print("FACTURA DE COMPRA");
    print("=" * 50);
    
    print("Producto".padRight(15) + 
          "Cant.".padRight(8) + 
          "Precio".padRight(10) + 
          "Subtotal".padRight(12));
    print("-" * 50);
    
    for (var item in carrito) {
      print(
        item.producto.nombre.padRight(15) +
        item.cantidadComprada.toString().padRight(8) +
        "\$${item.producto.precio}".padRight(10) +
        "\$${item.subtotal}".padRight(12)
      );
    }
    
    print("-" * 50);
    
    // Mostrar total
    print("TOTAL: \$$total".padLeft(42));
    
    print("=" * 50);
    print("¡Gracias por su compra!");
  }
  void resumenCarrito() {
    if (carrito.isEmpty) {
      print("🛒 El carrito está vacío");
      return;
    }
    
    print("\n📋 Resumen del Carrito:");
    for (var item in carrito) {
      print("• ${item.producto.nombre} x${item.cantidadComprada} = \$${item.subtotal}");
    }
    print("Total: \$$total");
  }
}