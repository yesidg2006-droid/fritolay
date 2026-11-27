# Catálogo Automatizable Frito-Lay Colombia 🍟
**Proyecto Universitario de Aplicación de Escritorio (Java Swing)**

Aplicación de escritorio interactiva, moderna y automatizable basada en el catálogo y portafolio oficial de **Frito-Lay Colombia 2027** (*DeTodito, Doritos, Margarita, NatuChips, Choclitos, Cheetos, Cheese Tris, Manimoto, Maní Frito-Lay, Chokis, Gamesa, Mamut y Quaker*).

Diseñada bajo una **Arquitectura en Capas (Layered / MVC)** para garantizar código limpio, modular y mantenible.

---

## 🏗️ Arquitectura del Sistema

El proyecto separa estrictamente la interfaz gráfica de la lógica de negocio y los datos:

```
src/com/fritolay/
├── model/             # [BACKEND] Modelos de datos POJO (Usuario, Producto, ItemCarrito, Pedido, Categoria, EstadoPedido)
├── repository/        # [BACKEND] Capa de Persistencia con guardado en disco /data/
│   ├── ProductoRepository.java   (Catálogo oficial con 84 productos reales Frito-Lay Colombia en COP)
│   ├── UsuarioRepository.java    (Persistencia de usuarios registrados con departamento)
│   └── PedidoRepository.java     (Historial de compras y pedidos frecuentes)
├── service/           # [BACKEND] Lógica de Negocio y Reglas
│   ├── AuthService.java          (Inicio de sesión, registro y validación)
│   ├── CatalogoService.java      (Búsquedas, filtros por marca/categoría y recomendación inteligente)
│   ├── CarritoService.java       (Gestión de ítems, descuentos por volumen y cálculo de envío)
│   └── PedidoService.java        (Procesamiento de órdenes, auto-restock y facturación digital)
├── util/              # Utilidades de diseño (UITheme corporativo Frito-Lay, botones antialiased, ImageUtil y CurrencyUtil)
├── view/              # [FRONTEND] Interfaz de Usuario Gráfica (Swing)
│   ├── auth/          # LoginFrame y RegistroDialog con selector de departamentos de Colombia
│   ├── components/    # TarjetaProducto (Card interactiva con imagen, precio distribuidor y precio sugerido)
│   └── dashboard/     # Ventana principal, Catálogo interactivo, Carrito, Auto-Restock y Perfil
└── Main.java          # Punto de entrada de la aplicación
```

---

## 🌟 Características y Ajustes Implementados

1. **Catálogo Oficial Frito-Lay 2027 (84 Productos Reales):**
   - Incorpora todas las referencias oficiales: *DeTodito (Familiar, Bolsaza, Extra Grande, Paketón)*, *Doritos (Mega Queso, Flamin' Hot, Dinamita)*, *Papas Margarita (Pollo, Limón, Natural, Onduladas, Receta Clásica)*, *NatuChips (Verde y Maduro)*, *Choclitos*, *Cheetos (Boliqueso, Maxi, Trisitos)*, *Cheese Tris*, *Manimoto & Maní Frito-Lay*, *Galletas Chokis*, *Gamesa Dulce Navidad*, *Mamut* y *Galletas Quaker Integrales*.
   - Los productos incluyen su precio distribuidor y su **precio sugerido de venta**.

2. **Ubicación por Departamentos de Colombia:**
   - Se selecciona directamente entre los **32 departamentos de Colombia (+ Bogotá D.C.)**.



3. **Recomendación Inteligente de Snacks:**
   - Filtro *"⭐ Especialmente para mí"*, que prioriza los productos que coinciden con los sabores (Pollo, Limón, Queso, BBQ, Picante, etc.) y marcas favoritas del usuario.

4. **Módulo de Automatización "Auto-Restock":**
   - Botón **"⚡ Reordenar mi último pedido con 1 Clic"**: Carga instantáneamente la última orden al carrito de compras sin buscar ítem por ítem.

5. **Reglas de Descuento y Envío en Colombia:**
   - Precios reales en pesos colombianos (COP).
   - **Descuento por volumen:** 10% automático si la orden contiene 4 o más paquetes.
   - **Envío Gratis:** Automático para compras superiores a $20.000 COP (en compras menores: tarifa de $4.500 COP).

---

## 🚀 ¿Cómo Ejecutar la Aplicación?

### Opción 1: Con los archivos ejecutables incluidos (.bat)
- Haz doble clic en `ejecutar_app.bat` para iniciar la aplicación inmediatamente.
- Si modificas el código, haz doble clic en `compilar.bat`.

### Opción 2: Desde la terminal (PowerShell / CMD)
```powershell
# Compilar
javac -encoding UTF-8 -d bin (Get-ChildItem -Path src -Filter *.java -Recurse | Select-Object -ExpandProperty FullName)

# Ejecutar
java -cp bin com.fritolay.Main
```

### Opción 3: En IntelliJ IDEA / Eclipse
1. Abre la carpeta del proyecto en IntelliJ IDEA.
2. Marca la carpeta `src` como **Sources Root** (clic derecho en `src` -> *Mark Directory as* -> *Sources Root*).
3. Abre `src/com/fritolay/Main.java` y presiona el botón verde de **Run**.

---

## 🔑 Credenciales de Acceso Rápido (Demo)
- **Usuario:** `yesid`
- **Contraseña:** `1234`
- **Departamento predeterminado:** `Norte de Santander`
*(También puedes crear nuevas cuentas desde el botón "Regístrate aquí" del Login).*
