# Prompt Maestro — CompraClara (App Móvil Local de Administración de Compras y Ventas)

> **Nombre de la aplicación:** CompraClara  
> **Estado del documento:** Versión Final v1.0 — Listo para desarrollo  
> **Plataforma y Stack:** **Flutter (Dart)** — Multiplataforma (**Móvil y Tablet**, orientación **Vertical y Horizontal**), iniciando pruebas y uso diario en **Android** (preparada para **iOS**).  
> **Persistencia:** **100% Local (offline-first)** en el dispositivo mediante **SQLite** + almacenamiento local de imágenes.  
> **Giro de negocio:** Venta de ropa y accesorios de belleza para hombre y mujer.  
> **Moneda y formatos:** Dólar estadounidense (`USD`, símbolo `$`, 2 decimales) · Fechas `dd-mm-AAAA`.

---

## 1. Objetivo General y Contexto

Construir **CompraClara**, una aplicación multiplataforma en **Flutter** (adaptativa para **móvil y tablet**, en orientación **vertical y horizontal**) que funcione **100% local en el dispositivo** (sin servidor ni dependencia de internet), diseñada para administrar un negocio de **ropa y accesorios de belleza para hombre y mujer** bajo un modelo operativo **orientado por Compras (lotes de mercadería)**.

La aplicación debe permitir:
1. Mantener **varias compras habilitadas simultáneamente**, identificadas con su categoría y fecha (ej.: `COMPRA 1 - BLUSAS [11-12-2026]`, `COMPRA 2 - LENCERÍA [15-12-2026]`), indicando en cada compra si permite o no **abonos parciales / pago por partes**.
2. Gestionar el inventario de productos de cada compra (con precio de compra, precio de venta, stock, fotos y eliminación lógica con recálculo automático de inversión).
3. Registrar **ventas multiproducto que pueden combinar artículos de distintas compras habilitadas** usando un buscador rápido, reservando stock desde `PENDIENTE` / `EN_ABONOS` y confirmando como `EFECTIVA` al completarse el pago en efectivo o mediante comprobante(s) de transferencia.
4. Gestionar **abonos parciales con fecha de cobro** (solo en las compras que lo habiliten), disparando **notificaciones locales el día de cobro** y permitiendo enviar **recordatorios asistidos por WhatsApp** en 1 toque.
5. Generar **catálogos visuales de productos disponibles (PDF + compartir individual por WhatsApp)** sin exponer costos, **comprobantes visuales de venta (imagen PNG/PDF)** con el logo del negocio y **reportes de cierre de compra (PDF y CSV/Excel)**.
6. Visualizar el desempeño diario en una **Pantalla de Inicio (Home)** y las métricas completas en un **Dashboard dinámico filtrado por compra**, separando siempre los valores de productos de los gastos adicionales/envíos.
7. Proteger la información financiera con **seguridad local opcional (PIN + Biometría)** y **Modo Privacidad (ocultar montos 👁️)**, administrar identidad de empresa, cuentas bancarias, categorías, plantillas de mensajes, **8 temas pastel (4 claros y 4 oscuros)** y **respaldo local manual y automático programable (exportar/importar `.zip`)**.

---

## 2. Arquitectura y Principios Técnicos

- **Framework:** **Flutter** (Dart) con arquitectura limpia por capas (`data` / `domain` / `presentation`) y gestión de estado reactiva (ej. Riverpod o Bloc).
- **Base de datos local:** **SQLite** mediante **`drift`** (SQLite nativo en Android/iOS + SQLite WASM en Flutter Web para QA visual con Playwright), con soporte de migraciones versionadas, claves foráneas activas (`PRAGMA foreign_keys = ON`) y transacciones atómicas para operaciones de stock/ventas.
- **Almacenamiento multimedia local y compresión automática:** Carpeta interna dedicada dentro del directorio de la app, guardando **rutas relativas** en SQLite para garantizar portabilidad al restaurar backups en otro celular. Toda imagen cargada (logo, fotos de productos, comprobantes de transferencia) se **comprime y redimensiona automáticamente** (máx. ~1280px, JPEG ~80% de calidad → ~150–250 KB legibles) para optimizar el almacenamiento y mantener los backups `.zip` ligeros:
  - `media/logo/` (logo de la empresa)
  - `media/products/` (fotos de productos)
  - `media/receipts/` (comprobantes de transferencia subidos)
  - `media/exports/` (notas de venta, catálogos y reportes generados temporalmente para compartir)
- **Eliminación lógica (*soft delete*):** Todas las entidades principales (`purchases`, `products`, `sales`, `sale_payments`, `stock_adjustments`, `customers`, `categories`, `bank_accounts`) utilizan eliminación lógica (`is_deleted`, `deleted_at`) para conservar trazabilidad contable y permitir su restauración desde la **Papelera**.
- **Seguridad y notificaciones locales:** Almacenamiento seguro del PIN (hash salteado / `flutter_secure_storage`), autenticación biométrica (`local_auth`) y recordatorios locales programados en el dispositivo (`flutter_local_notifications`) para fechas de cobro de abonos y backups.
- **Precisión monetaria:** Cálculos financieros exactos (redondeo controlado a 2 decimales o manejo en centavos enteros) para evitar errores de punto flotante en descuentos, prorrateos, abonos y ganancias.
- **Preparación para escalabilidad v2 (Punto de Venta Web para Clientes):** Aunque v1 opera 100% local, la arquitectura desacoplada (`data` / `domain` / `presentation`) y la BD incluyen identificadores globales `uuid`, marcas `updated_at`, visibilidad pública de catálogo (`is_public_catalog`) y canal de origen de venta (`channel`) para permitir en una futura v2 sincronizar con un backend en la nube que alimente un **Punto de Venta Web** donde los clientes gestionen sus propias compras sin rehacer la base de datos.

---

## 3. Identidad Visual, UI/UX, Seguridad y Sistema de Temas

- **Splash Screen:** Pantalla inicial breve con el logo de **CompraClara** (o el logo configurado de la empresa) adaptado al tema pastel activo mientras inicializa SQLite y evalúa Onboarding / Bloqueo de seguridad.
- **Diseño UI/UX Responsivo y Adaptativo (Móvil + Tablet · Vertical + Horizontal):**
  - Interfaz moderna, limpia, intuitiva y rápida de operar en **teléfonos móviles y tablets**, con soporte nativo para orientación **vertical (Portrait)** y **horizontal (Landscape)** sin bloquear rotación.
  - **Breakpoints adaptativos:**
    - **Compacto / Móvil Vertical (`< 600dp`):** Barra de navegación inferior (`NavigationBar` de 5 pestañas), listas de 1 columna y formularios/modales tipo bottom-sheet o pantalla completa.
    - **Mediano / Móvil Horizontal y Tablet Vertical (`600dp – 899dp`):** Barra lateral compacta (`NavigationRail` izquierdo para aprovechar altura en horizontal) y grillas de 2 columnas en Compras, Productos, Catálogo y KPIs del Dashboard.
    - **Expandido / Tablet Horizontal (`>= 900dp`):** `NavigationRail` extendido con etiquetas, diseño **Maestro-Detalle (*Master-Detail*)** en pantallas clave (ej. listado de Compras + detalle de productos lado a lado; buscador multi-compra + carrito de Venta simultáneos; Dashboard en 3–4 columnas de KPIs + gráficas en paralelo).
  - Manejo seguro de rotación y teclado (`SafeArea` + contenedores desplazables en todos los formularios/diálogos para evitar `RenderFlex overflow`).
  - Tipografía clara para montos en `USD $`, etiquetas visuales de estado bien diferenciadas (`Pendiente`, `En Abonos`, `Efectiva`, `Cancelada`, `Por entregar`, `Entregado`) y desgloses financieros transparentes.
- **Seguridad y Privacidad:**
  - **Bloqueo de App opcional (activable en Admin):** Protección mediante **PIN local (4 o 6 dígitos)** y/o **Biometría del celular (huella digital / Face ID)**, con auto-bloqueo configurable (`Inmediato`, `1 min`, `5 min`) al salir/minimizar la app.
  - **Recuperación local de PIN olvidado:** Al configurar el PIN por primera vez, se define obligatoriamente una **pregunta secreta** (respuesta almacenada como hash seguro) y se genera un **código de recuperación de 8 dígitos** que permite restablecer el PIN localmente sin perder los datos.
  - **Modo Privacidad (Ocultar montos 👁️):** Botón rápido en cabecera de **Inicio**, **Dashboard** y **Compras** que enmascara temporalmente montos de costos, inversión y ganancias con `••••` para mostrar la pantalla a un cliente o en público sin exponer cifras sensibles.
- **Modos de apariencia:** Selector en Administración para `Modo Claro`, `Modo Oscuro` y `Seguir al sistema`.
- **8 Temas de Colores Pastel (4 Claros + 4 Oscuros):**
  - **Modo Claro (4 temas pastel):**
    1. **Rosa Polvo (*Pastel Rose*)** — suave y orientado a moda/belleza.
    2. **Lavanda Suave (*Pastel Lavender*)** — elegante y contemporáneo.
    3. **Menta Salvia (*Pastel Sage Mint*)** — fresco y limpio.
    4. **Durazno Crema (*Pastel Peach*)** — cálido y boutique.
  - **Modo Oscuro (4 temas pastel):**
    1. **Rosa Nocturno (*Dark Rose Pastel*)**
    2. **Lavanda Nocturna (*Dark Lavender Pastel*)**
    3. **Menta Nocturna (*Dark Mint Pastel*)**
    4. **Durazno Nocturno (*Dark Peach Pastel*)**
  - Cada tema debe garantizar contraste legible (WCAG AA) en textos, tarjetas de KPIs, estados (`Pendiente`, `En Abonos`, `Efectiva`, `Cancelada`, `Por entregar`, `Entregado`) y gráficas del Dashboard.

---

## 4. Especificación Detallada por Módulos

### 4.0. Pantalla de Inicio (Home)

Primera pantalla al ingresar a la aplicación (tras el Splash, Onboarding único y/o pantalla de desbloqueo si está activa):

- **Cabecera:** Saludo personalizado con logo y nombre de la empresa + botón rápido de **Modo Privacidad (👁️ ocultar/mostrar montos)**.
- **Acciones rápidas:** Botones destacados `+ Nueva Venta`, `+ Nueva Compra` y acceso directo a **Catálogo**.
- **Resumen del día:** Ventas efectivas hoy, cobros/abonos recibidos hoy y saldo total pendiente por cobrar.
- **Agenda de Cobros (Hoy y Vencidos):** Listado prioritario de clientes con abonos parciales programados para hoy o atrasados, con botones en 1 toque para **Cobrar por WhatsApp (envío asistido)** y **Registrar abono**.
- **Pedidos por Entregar:** Tarjeta/listado rápido de ventas activas o pagadas cuyo estado de entrega sigue `POR_ENTREGAR` para no olvidar despachos.
- **Pendientes por confirmar:** Acceso directo a ventas pendientes esperando comprobante de transferencia.
- **Aviso de respaldo:** Banner discreto si el respaldo programado/externo requiere atención.
- **Accesos a Compras Habilitadas:** Tarjetas compactas con el progreso de stock de las compras activas.

---

### 4.1. Módulo de Compras (Lotes)

Es el eje principal de control de inventario e inversión.

- **Múltiples compras habilitadas:** El usuario puede tener varias compras en estado `HABILITADA` de forma simultánea.
- **Configuración de Abonos Parciales por Compra:**
  - Interruptor explícito al crear/editar una compra: **`Permite abonos parciales / pago por partes`** (`allows_partial_payments`, desactivado por defecto).
  - Solo las compras con esta opción activada permiten registrar ventas bajo modalidad de pago por partes.
- **Formato del nombre con Categoría:**
  - Al crear una compra, el usuario selecciona una **Categoría** del catálogo configurado en Administración (ej.: *Blusas, Faldas, Ropa, Lencería, Accesorios, Belleza*).
  - Nomenclatura generada automáticamente (editable):  
    `COMPRA <N> - <CATEGORÍA> [dd-mm-AAAA]`  
    *(Ej.: `COMPRA 1 - BLUSAS [11-12-2026]`, `COMPRA 2 - ACCESORIOS [15-12-2026]`)*
- **Gastos adicionales de la Compra (Opcional):**
  - Campos opcionales `additional_expenses` (`USD $`, por defecto `$0.00`) y `additional_expenses_note` (ej.: *"Envío del proveedor / Flete / Embalaje"*).
  - La **Inversión Total de la Compra** se calcula como:  
    `Inversión Total = Suma(cantidad_inicial × precio_compra de productos activos) + gastos_adicionales`.
  - Se muestra siempre desglosado: *Inversión en mercadería* + *Gastos adicionales* = *Inversión total*.
- **Estados de la Compra:**
  - `HABILITADA`: Disponible para administrar inventario, visible en el buscador del módulo de Ventas y seleccionable en el Dashboard.
  - `COMPLETADA`: Compra finalizada (cerrada manualmente o sugerida al llegar al 100% vendido). Conserva su historial consultable.
  - `ANULADA` (borrado lógico): Retirada del flujo activo sin perder registro histórico.
- **Pantalla de Listado de Compras:**
  - Buscador y filtros por estado y categoría.
  - Cada tarjeta muestra: nombre completo, estado, inversión total, progreso de unidades (`vendidas / totales` + reservadas + disponibles) y barra visual de avance.
- **Pantalla de Detalle de Compra:**
  - Pestañas o secciones internas: **Productos / Stock**, **Ventas de esta compra** y **Resumen rápido** (inversión, gastos adicionales, recuperado, abonos, ganancia).
  - **Botón Exportar Reporte de Compra:** Genera y comparte el cierre/estado completo de esa compra en **PDF** (con logo y resumen financiero) o **CSV/Excel** (detalle tabular de inventario y ventas).

---

### 4.2. Módulo de Productos (Inventario por Compra)

Cada producto pertenece a una Compra específica.

- **Operaciones y carga ágil:** Crear, editar, listar, buscar, filtrar, **duplicar** y **eliminar lógicamente**:
  - **`Guardar y agregar otro`:** Botón dedicado en el formulario de creación que mantiene seleccionada la compra, categoría y género para registrar lotes grandes (ej. 50+ prendas) en serie rápidamente.
  - **`Duplicar producto`:** Acción en 1 toque desde el listado para clonar nombre, categoría, género, costo, precio, marca y foto (ideal para misma prenda en distinta talla o color).
  - **Compartir producto individual por WhatsApp:** Desde cualquier producto con `stock_disponible > 0`, botón de 1 toque para enviar al cliente la **foto + nombre + talla/color + precio de venta** (sin mostrar jamás el precio de compra).
- **Campos del producto:**
  - `nombre` *(obligatorio)*.
  - `categoria_id` *(obligatorio; hereda la categoría de la compra por defecto, modificable)*.
  - `genero` — `Mujer` | `Hombre` | `Unisex`.
  - `cantidad_inicial` *(obligatorio; por defecto `1` para artículos únicos o `N` para varias unidades del mismo artículo)*.
  - `precio_compra` *(obligatorio, USD $)* — costo unitario.
  - `precio_venta` *(obligatorio, USD $)* — precio unitario sugerido.
  - `talla`, `color`, `marca`, `sku`, `notas` *(opcionales)*.
  - `is_public_catalog` *(por defecto `1`; indica si el producto es visible en el Catálogo PDF local y preparado para el futuro Punto de Venta Web)*.
  - `image_path` *(opcional)* — foto local tomada con cámara o galería (comprimida automáticamente).
  - `is_deleted` — eliminación lógica.
- **Stock en tiempo real y Salidas sin venta (Uso propio / Regalo / Merma):**
  - `stock_disponible = cantidad_inicial - unidades_vendidas_efectivas - unidades_reservadas (PENDIENTE y EN_ABONOS) - unidades_salidas_sin_venta`.
  - **Edición controlada de `cantidad_inicial`:** Se permite editar la cantidad inicial de un producto incluso si ya tiene ventas asociadas, siempre que `nueva_cantidad_inicial >= (vendidas_efectivas + reservadas + salidas_sin_venta)`, recalculando automáticamente la inversión de la compra.
  - **Registro de salidas sin venta (`stock_adjustments`):** Permite dar de baja unidades especificando tipo (`USO_PROPIO`, `REGALO`, `MERMA_DANADO`), cantidad y motivo. Descuenta del `stock_disponible` **sin contar como venta** y **sin reducir la inversión real pagada al proveedor** (se visualiza como costo absorbido en el Dashboard).
- **Reglas estrictas de eliminación lógica y recálculo:**
  1. **Si el producto tiene ventas asociadas (`PENDIENTE`, `EN_ABONOS` o `EFECTIVA`):** **NO se permite eliminarlo.** La app muestra una alerta explicando que el producto tiene ventas registradas y **sugiere cancelar/eliminar primero esas ventas** (incluyendo un botón directo para verlas) antes de poder eliminar el producto.
  2. **Si el producto NO tiene ventas asociadas:** Se marca con eliminación lógica (`is_deleted = 1`) y la app **recalcula automáticamente la inversión en mercadería, la inversión total y el total de unidades** de su compra (pudiendo restaurarse desde la **Papelera** en Admin).

---

### 4.2.1. Módulo / Sección de Catálogos (Productos Disponibles)

Accesible desde **Inicio**, **Compras** y el menú rápido, pensado para vender por WhatsApp y redes sociales:

- **Productos incluidos:** Únicamente artículos activos de compras `HABILITADAS` con **`stock_disponible > 0`** y **`is_public_catalog = 1`**.
- **Filtros de armado de catálogo:** Filtrar por una o varias **Compras**, **Categoría** (ej. solo Blusas o Belleza), **Género** (`Mujer`, `Hombre`, `Unisex`) o selección manual de artículos.
- **Opciones de visualización:** Muestra siempre foto, nombre, talla/color (opcional) y **precio de venta** (`USD $`). **Nunca** expone el precio de compra ni costos internos.
- **Generación y envío:**
  - **Catálogo en PDF profesional:** Portada/encabezado con **logo, nombre de empresa, WhatsApp y redes sociales**, grilla visual de productos con precios usando el estilo de la app, listo para compartir directo por WhatsApp o guardar en el celular.
  - **Compartir producto individual / tarjetas:** Envío directo de imagen + descripción + precio a clientes por WhatsApp.

---

### 4.3. Módulo de Ventas, Comprobantes y Clientes

- **Registro de Venta Multi-Compra y Multiproducto:**
  - Desde el módulo de Ventas se puede armar una venta con **uno o varios productos** pertenecientes a **cualquier compra en estado `HABILITADA`** (permitiendo combinar productos de distintas compras en una misma venta).
  - **Buscador rápido de productos:** Buscador instantáneo dentro de la pantalla de nueva venta (busca por nombre, compra, categoría, talla o color), mostrando claramente la compra de origen, precio de venta y `stock_disponible` en tiempo real.
  - **Precios negociables y descuentos:**
    - Permite ajustar el precio unitario de cualquier producto en el carrito.
    - Permite aplicar descuentos (`$` o `%`) por ítem o sobre el subtotal de productos.
    - **Advertencia visual por venta bajo costo:** Si el precio negociado o el descuento deja un producto por debajo de su `precio_compra`, la app **permite continuar** (útil para remates/liquidaciones) pero muestra una **advertencia visual clara** indicando la pérdida estimada en ese ítem.
    - *(Regla contable interna: si se aplica un descuento global en una venta multi-compra, se prorratea proporcionalmente al subtotal de cada ítem para que las métricas y ganancias por compra en el Dashboard sean 100% exactas).*
- **Desglose obligatorio de Envío a Domicilio (Adicionales):**
  - Campo dedicado `shipping_fee` (`USD $`, opcional, por defecto `$0.00`).
  - El valor de envío **nunca se mezcla con los valores ni con las ganancias de los productos**.
  - En la pantalla de venta, detalle, comprobante visual, mensaje de WhatsApp y Dashboard se muestra siempre el desglose separado:
    - Subtotal de productos
    - Descuento (`- $`)
    - **Subtotal neto de productos**
    - **Valor de envío a domicilio (adicional)**
    - **Total a pagar**
- **Datos del Cliente:**
  - `nombre` *(obligatorio)*.
  - `telefono` *(opcional, código de país + número para WhatsApp)*.
  - `email` *(opcional; preparado para confirmaciones o acceso en el futuro Punto de Venta Web)*.
  - `direccion` *(opcional, ideal para envíos)*.
  - `notas` *(opcional)*.
  - Directorio local reutilizable para seleccionar clientes existentes o crear uno nuevo sin salir del flujo de venta.
- **Modalidad de Abonos Parciales / Pago por Partes (solo en compras habilitadas para ello):**
  - En el flujo de venta aparece el interruptor **"Pago por partes / Abonos"** (`is_installment`) **únicamente si todos los productos del carrito pertenecen a compras con `allows_partial_payments = 1`** (si algún producto pertenece a una compra que no lo permite, se deshabilita indicando cuál producto/compra requiere pago completo).
  - Al marcar **Pago por partes / Abonos**:
    - Es **obligatorio indicar la Fecha de cobro / próximo abono** (`next_payment_date`) mientras exista saldo pendiente (`balance_due > 0`).
    - Se puede registrar un primer abono inicial (`$0` si solo se aparta con fecha de pago, o un abono `> $0` en `EFECTIVO` o `TRANSFERENCIA` adjuntando su comprobante).
    - Cada abono queda registrado en el historial de pagos de la venta (`sale_payments`) con fecha, monto, método, comprobante (si es transferencia) y notas.
    - **Notificación local en la fecha de cobro + WhatsApp asistido:** La app programa automáticamente una notificación local en el celular para la `next_payment_date` indicando el nombre del cliente y saldo pendiente. Al abrirla (o desde la Agenda de Cobros en Inicio), el usuario puede:
      1. Enviar en 1 toque un **recordatorio asistido por WhatsApp** (con plantilla `PAYMENT_REMINDER`, detalle de lo abonado, saldo restante y datos bancarios).
      2. **Registrar un nuevo abono** (efectivo o transferencia con comprobante) y fijar la nueva fecha del siguiente cobro si aún queda saldo. Cuando los abonos cubren el 100% del total, la venta pasa automáticamente a **`EFECTIVA`**.
- **Estados de la Venta y Gestión de Stock:**
  1. **`PENDIENTE`:**
     - **Descuenta/reserva el stock de inmediato** al guardar la venta (`paid_amount = 0`).
     - **Editable:** Mientras permanezca en estado `PENDIENTE`, el usuario puede editarla (agregar/quitar productos, cambiar cantidades, descuentos, envío o datos del cliente), recalculando y ajustando el stock reservado de forma atómica.
     - No cuenta como ingreso cobrado ni ganancia efectiva en el Dashboard (se refleja aparte como *Pendiente por cobrar* y *Unidades reservadas*).
  2. **`EN_ABONOS` (Pago Parcial en Curso):**
     - Exclusivo de ventas marcadas con **Pago por partes / Abonos** que ya tienen al menos un abono confirmado (`0 < paid_amount < grand_total`).
     - Mantiene el stock reservado y exige `next_payment_date` activa para notificación local de cobro.
     - No permite alterar productos/precios ya pactados (para proteger el historial de abonos recibidos); permite **registrar nuevos abonos**, cambiar fecha de próximo cobro o **anular** con confirmación.
     - En el Dashboard se reporta de forma transparente como **Abonos cobrados en caja** + **Saldo pendiente por cobrar**.
  3. **`EFECTIVA` (Confirmada / Pagada al 100%):**
     - Pasa a `EFECTIVA` únicamente cuando el 100% del pago está cubierto mediante:
       - Pago único en **`EFECTIVO`**, **o**
       - Pago único por **`TRANSFERENCIA`** con **comprobante adjunto** (cámara o galería, comprimido automáticamente, almacenado localmente y visualizable con zoom), **o**
       - Último abono que completa el 100% del saldo en una venta `EN_ABONOS`.
     - **No editable en montos/productos:** Una vez marcada como `EFECTIVA`, queda bloqueada para edición de ítems/precios a fin de proteger la contabilidad (si hubo error o devolución, debe anularse a `CANCELADA`). **Excepción permitida:** se permite **reemplazar la foto del comprobante** (si se subió una imagen equivocada) y actualizar el **Estado de Entrega**.
     - Solo las ventas `EFECTIVAS` suman a las ventas consolidadas y ganancias netas definitivas del Dashboard.
  4. **`CANCELADA` (Anulación / Eliminación lógica):**
     - Aplica a ventas `PENDIENTE`, `EN_ABONOS` o `EFECTIVA` (previa confirmación del usuario, permitiendo ingresar un **motivo opcional**, ej. devolución o corrección para eliminar un producto).
     - Si la venta tenía pagos registrados (`EN_ABONOS` o `EFECTIVA`), **anula lógicamente también sus registros asociados en `sale_payments`** y muestra un **aviso claro con el monto total ya cobrado/abonado** (recordando gestionar la devolución al cliente si corresponde).
     - **Devuelve automáticamente el stock** de cada producto a su compra correspondiente y **cancela las notificaciones locales de cobro pendientes**, actualizando de inmediato el Dashboard.
- **Estado de Entrega Independiente del Estado de Pago (`delivery_status`):**
  - Toda venta activa (`PENDIENTE`, `EN_ABONOS` o `EFECTIVA`) cuenta con un indicador separado: **`POR_ENTREGAR`** (por defecto) o **`ENTREGADO`** (registrando `delivered_at`).
  - Permite filtrar pedidos pendientes de despacho en **Ventas** y visualizarlos en la **Pantalla de Inicio** (evitando olvidar entregar pedidos ya pagados por transferencia).
- **Comprobante / Nota de Venta Visual (Imagen PNG y PDF):**
  - Para cualquier venta (`PENDIENTE`, `EN_ABONOS` o `EFECTIVA`), el usuario puede generar con un toque una **nota de venta elegante** con:
    - Logo y nombre de la empresa (configurados en Admin) + teléfono/redes.
    - Código de venta, fecha y estado (`PENDIENTE DE PAGO`, `EN ABONOS — Pagado / Saldo pendiente + Fecha próximo cobro`, o sello `PAGADO / EFECTIVA`).
    - Datos del cliente.
    - Tabla detallada de productos (cantidad, descripción, precio unitario, descuento, subtotal).
    - Desglose separado de **Valor de envío a domicilio**, historial resumido de abonos (si aplica) y **Total / Saldo pendiente**.
    - Si está `PENDIENTE` o `EN_ABONOS`: bloque opcional con los **datos bancarios** configurados para transferencia.
    - Mensaje de agradecimiento del negocio.
  - Opciones directas: **Compartir como Imagen PNG** o **Compartir como PDF** (ideal para enviar por WhatsApp) y guardar en el dispositivo.
- **Notificaciones por WhatsApp (Fase 1 Asistida + Fase 2 Maquetada):**
  - **Fase 1 (MVP — 100% Local, Envío Asistido en 1 toque):**
    - Si el cliente tiene teléfono, abre directamente WhatsApp / WhatsApp Business (`wa.me` / Intent nativo) con un mensaje prellenado desde las plantillas configurables (incluyendo desglose de productos, envío aparte, total y datos bancarios si está pendiente). También permite compartir directamente el comprobante en imagen/PDF hacia WhatsApp.
  - **Fase 2 (Maquetado para Automatización Futura):**
    - Arquitectura desacoplada con interfaz `WhatsAppNotificationService` (`AssistedWhatsAppService` activa en v1 + stub documentado `WhatsAppCloudApiService` para futura conexión con Meta Cloud API).
    - Base de datos y UI ya listas con teléfono remitente del negocio (código de país + número), teléfonos normalizados de clientes y gestor de plantillas de mensajes.

---

### 4.4. Módulo Dashboard (Métricas por Compra)

- **Filtro principal por Compra:**
  - Selector superior con las **Compras `HABILITADAS`** (más opción secundaria para consultar compras `COMPLETADAS` o una vista consolidada general del negocio).
  - Al elegir una compra habilitada, todos los KPIs, barras y gráficas se recalculan dinámicamente para esa compra.
- **Métricas y KPIs por Compra:**
  - **Inversión Total (`$`):** Desglosada en *Inversión en productos activos* + *Gastos adicionales de la compra*.
  - **Ventas Efectivas de Productos (`$`):** Ingresos reales cobrados por productos de esa compra *(sin envíos)*.
  - **Ganancia Bruta de Productos (`$` y `%` margen):** Suma de `(precio_venta_final_neto - precio_compra) × cantidad` en ventas `EFECTIVAS`.
  - **Ganancia Neta Real de la Compra (`$`):** Ganancia sobre productos considerando la cobertura de los *gastos adicionales* de la compra.
  - **Recuperación de Inversión (Punto de Equilibrio):**
    - Porcentaje de la inversión total ya recuperado con ventas efectivas.
    - Monto faltante para cubrir el 100% de la inversión (o utilidad libre acumulada una vez superado el punto de equilibrio).
  - **Pendiente por Cobrar (`$`):** Monto restante por cobrar sumando ventas `PENDIENTE` y saldos faltantes de ventas `EN_ABONOS` (desglosando aparte los **Abonos ya cobrados** en caja).
  - **Adicionales / Envíos a Domicilio (`$`):** Total de envíos registrados en ventas asociadas a la compra, mostrado en tarjeta independiente (nunca mezclado en ganancias).
  - **Avance de Inventario:**
    - Total de unidades activas · Vendidas efectivas · Reservadas (`PENDIENTE` / `EN_ABONOS`) · Salidas sin venta (`Uso propio / Regalo / Merma`) · Disponibles en stock.
    - Barra visual de progreso hacia liquidar el 100% de la compra.
  - **Salidas sin venta (Costo absorbido `$`):** Detalle informativo de unidades dadas de baja por uso propio, regalo o merma (sin distorsionar las ventas ni reducir la inversión real).
  - **Valor del Stock Restante (`$`):** Valorado al costo de compra y al precio de venta estimado (ganancia potencial restante).
  - **Desglose por Método de Pago:** Efectivo vs. Transferencia (`$` y cantidad de pagos/ventas).
  - **Desglose por Género / Categoría:** Distribución visual (Mujer / Hombre / Unisex).
  - **Exportación de Reporte de Compra:** Botón directo para generar **PDF** o **CSV/Excel** del resumen e inventario/ventas de la compra seleccionada.

---

### 4.5. Módulo de Administración, Onboarding Inicial y Configuración

0. **Configuración Inicial Única (Onboarding al primer inicio en un dispositivo):**
   - La primera vez que se abre **CompraClara** en un dispositivo nuevo (con `onboarding_completed = 0`), la app solicita configurar **una sola vez** los datos base del negocio antes de entrar a la pantalla principal:
     - Nombre de la empresa / tienda *(obligatorio)*.
     - Logo de la empresa *(opcional, desde cámara o galería)*.
     - País y código telefónico por defecto (**Ecuador `+593`** preseleccionado, editable a cualquier otro país) + teléfono WhatsApp del negocio.
     - Dirección / redes sociales y tema pastel favorito *(opcionales, editables luego en Admin)*.
   - Incluye un acceso directo **"¿Ya tienes un respaldo? Importar Backup `.zip`"** para migrar fácilmente desde otro celular sin llenar el formulario de cero.
1. **Perfil de la Empresa:**
   - Edición posterior de todos los datos del negocio: logo (imagen local), nombre de la empresa, país y teléfono (prefijo internacional por defecto Ecuador `+593`, preparado para WhatsApp y futuras notificaciones automáticas), dirección, redes sociales, mensaje de agradecimiento en recibos, moneda (`USD $`).
2. **Cuentas Bancarias (Datos de Transferencia):**
   - CRUD con borrado lógico (`banco`, `tipo_cuenta`, `numero_cuenta`, `titular`, `identificacion`, `es_principal`).
   - Botón rápido para copiar datos y opción de incluirlos automáticamente en mensajes WhatsApp y notas de venta pendientes.
3. **Gestión de Categorías:**
   - CRUD con borrado lógico de categorías (con datos semilla editables: *Blusas, Faldas, Ropa, Lencería, Accesorios, Belleza*).
4. **Directorio de Clientes:**
   - Listado, búsqueda, edición, eliminación lógica e historial de compras por cliente.
5. **Notificaciones WhatsApp y Plantillas (Fase 1 + Maquetado Fase 2):**
   - Editor de plantillas con variables (`{negocio}`, `{cliente}`, `{detalle}`, `{descuento}`, `{envio}`, `{total}`, `{abonado}`, `{saldo}`, `{fecha_cobro}`, `{datos_bancarios}`).
   - Panel visual informativo de *"Envío automático (Próximamente — WhatsApp Cloud API)"* mostrando el teléfono del negocio configurado.
6. **Seguridad y Privacidad:**
   - Activar/desactivar **Bloqueo de App con PIN (4–6 dígitos)** y **Biometría (huella/Face ID)**.
   - Configurar **recuperación local de PIN** (pregunta secreta + código de recuperación de 8 dígitos).
   - Configurar tiempo de **auto-bloqueo** (`Inmediato`, `1 min`, `5 min`).
   - Preferencia de **Modo Privacidad** (ocultar montos por defecto o toggle manual rápido 👁️).
7. **Apariencia y Temas:**
   - Modo `Claro` / `Oscuro` / `Sistema` + selector visual con vista previa de los **4 temas pastel claros** y **4 temas pastel oscuros**.
8. **Papelera (Restauración de Eliminados Lógicos):**
   - Vista agrupada por entidad (Compras, Productos, Categorías, Clientes, Cuentas bancarias) que permite **restaurar** elementos eliminados por error, recalculando inversión/stock automáticamente al restaurar productos.
9. **Backup Local (Manual y Automático Programable):**
   - **Exportar Backup Manual:** Empaqueta en un único archivo `.zip` (`CompraClara_Backup_dd-mm-AAAA_HHmm.zip`) la base de datos SQLite + toda la carpeta `media/` (logo, fotos de productos, comprobantes de transferencia) y permite guardarlo o compartirlo (Descargas, Google Drive, Telegram, etc.).
   - **Importar / Restaurar Backup:** Selecciona un `.zip`, valida estructura e integridad, genera un respaldo preventivo automático antes de sobrescribir, restaura SQLite + imágenes y recarga la aplicación limpiamente.
   - **Sección de Respaldo Automático Configurable:**
     - Permite al usuario activar y elegir la **frecuencia** (`Desactivado`, `Diario`, `Cada 3 días`, `Semanal`, `Quincenal`, `Mensual`).
     - Ejecuta copias rotativas automáticas en almacenamiento local (conservando los últimos 5 respaldos para no saturar memoria) y muestra una **notificación local / aviso en Inicio** cuando vence el período para recordar exportar una copia externa fuera del celular.

---

## 5. Diseño de Base de Datos Relacional (SQLite con `drift`)

### 5.1. Principios de Construcción de la BD
- **Motor:** SQLite mediante **`drift`** (SQLite nativo en Android/iOS + SQLite WASM en Web para QA visual con Playwright), con **`PRAGMA foreign_keys = ON`** obligatorio en cada apertura de conexión, modo **`WAL`** (en móvil) y migraciones versionadas (`schemaVersion`).
- **Montos exactos en centavos (`INTEGER`):** Todos los valores monetarios (`*_cents`) se almacenan como enteros en centavos (`$12.50` → `1250`) para eliminar errores de punto flotante (`REAL`) en prorrateos, descuentos, abonos y ganancias.
- **Fechas estandarizadas:** Almacenadas en formato ISO-8601 (`TEXT` o `INTEGER` epoch UTC) para ordenamiento y filtros exactos en SQL, formateadas a `dd-mm-AAAA` en la interfaz.
- **Integridad referencial estricta (`ON DELETE RESTRICT`):** Ningún borrado físico rompe el historial; todo se maneja con **eliminación lógica (`is_deleted`)** y reglas de negocio en transacciones atómicas.
- **Fuente única de verdad de pagos (`sale_payments`):** Tanto un pago único (venta normal) como cada abono parcial se registra en `sale_payments`. Así `sales` no duplica comprobantes, el Dashboard jamás cuenta doble y se soportan pagos mixtos o múltiples transferencias de forma natural.
- **Secretos de seguridad fuera de SQLite:** Los hashes del PIN, respuesta secreta y código de recuperación se guardan en almacenamiento cifrado del dispositivo (`flutter_secure_storage`), nunca en texto plano en SQLite.
- **Llaves globales para sincronización futura (`uuid` + `updated_at`):** Todas las entidades operativas generan un `uuid` (v4 `UNIQUE`) y mantienen `updated_at` para permitir sincronización bidireccional sin colisiones con un futuro **Punto de Venta Web**.

---

### 5.2. Diagrama Entidad-Relación (Cardinalidades y FKs)

```mermaid
erDiagram
    categories ||--o{ purchases : "clasifica (1:N)"
    categories ||--o{ products : "categoriza (1:N)"
    purchases ||--o{ products : "contiene (1:N)"
    purchases ||--o{ stock_adjustments : "registra salidas (1:N)"
    products ||--o{ stock_adjustments : "ajusta stock (1:N)"
    customers ||--o{ sales : "realiza (1:N)"
    sales ||--|{ sale_items : "detalla (1:N)"
    products ||--o{ sale_items : "se vende en (1:N)"
    purchases ||--o{ sale_items : "atribuye a compra (1:N)"
    sales ||--o{ sale_payments : "recibe pagos/abonos (1:N)"
    bank_accounts ||--o{ sale_payments : "recibe transferencia opcional (1:N)"

    business_config {
        int id PK "CHECK id = 1 (Singleton)"
        int onboarding_completed
        text company_name
        text logo_path
        text country_name
        text phone_country_code
        text phone_number
        text currency_code
        text theme_mode
        text theme_palette_id
        int security_enabled
        int biometric_enabled
        int auto_lock_seconds
        int privacy_hide_amounts
        int auto_backup_frequency_days
        text last_backup_at
    }

    categories {
        int id PK
        text uuid UK
        text name
        int is_deleted
    }

    bank_accounts {
        int id PK
        text uuid UK
        text bank_name
        text account_type
        text account_number
        text holder_name
        int is_primary
        int is_deleted
    }

    message_templates {
        int id PK
        text template_key UK
        text title
        text body
        int is_active
    }

    purchases {
        int id PK
        text uuid UK
        int sequence_number UK
        int category_id FK
        text name
        text purchase_date
        text status
        int allows_partial_payments
        int additional_expenses_cents
        int is_deleted
    }

    products {
        int id PK
        text uuid UK
        int purchase_id FK
        int category_id FK
        text sku
        text name
        text gender
        int initial_qty
        int cost_price_cents
        int sale_price_cents
        int is_public_catalog
        text image_path
        int is_deleted
    }

    stock_adjustments {
        int id PK
        text uuid UK
        int purchase_id FK
        int product_id FK
        text adjustment_type
        int quantity
        int unit_cost_snapshot_cents
        text adjustment_date
        int is_deleted
    }

    customers {
        int id PK
        text uuid UK
        text name
        text phone_country_code
        text phone_number
        text email
        text address
        int is_deleted
    }

    sales {
        int id PK
        text uuid UK
        text sale_code UK
        int customer_id FK
        text channel
        text sale_date
        text status
        text delivery_status
        int is_installment
        text next_payment_date
        int products_subtotal_cents
        int discount_total_cents
        int products_net_total_cents
        int shipping_fee_cents
        int grand_total_cents
        int paid_amount_cents
        int balance_due_cents
    }

    sale_items {
        int id PK
        text uuid UK
        int sale_id FK
        int purchase_id FK
        int product_id FK
        int quantity
        int unit_cost_snapshot_cents
        int original_unit_price_cents
        int final_unit_price_cents
        int item_discount_cents
        int prorated_order_discount_cents
        int net_line_total_cents
        int line_profit_cents
    }

    sale_payments {
        int id PK
        text uuid UK
        int sale_id FK
        int bank_account_id FK "Nullable"
        text payment_date
        int amount_cents
        text payment_method
        text receipt_image_path
        int is_deleted
    }
```

---

### 5.3. Definición Detallada de Tablas, Relaciones, Restricciones e Índices

| # | Tabla | Claves Foráneas (FK) | Restricciones (`CHECK` / `UNIQUE`) y Campos Clave | Índices Recomendados |
| :-: | :--- | :--- | :--- | :--- |
| 1 | **`business_config`** | *(Singleton independiente)* | `id INTEGER PRIMARY KEY CHECK(id = 1)`, `onboarding_completed` (`0\|1`), `company_name`, `logo_path`, `country_name` (default `'Ecuador'`), `phone_country_code` (default `'+593'`), `phone_number`, `currency_code` (`'USD'`), `address`, `social_links`, `thank_you_message`, `theme_mode`, `theme_palette_id`, `security_enabled`, `biometric_enabled`, `security_recovery_question`, `auto_lock_seconds`, `privacy_hide_amounts`, `auto_backup_frequency_days`, `last_backup_at`, `reminder_hour`, `updated_at` | *(1 sola fila)* |
| 2 | **`bank_accounts`** | *(Independiente)* | `id PK`, `uuid TEXT UNIQUE NOT NULL`, `bank_name NOT NULL`, `account_type`, `account_number NOT NULL`, `holder_name NOT NULL`, `holder_id_doc`, `is_primary` (`0\|1`), `is_deleted`, `deleted_at`, `created_at`, `updated_at` | `idx_bank_accounts_active (is_deleted, is_primary)` |
| 3 | **`message_templates`** | *(Independiente)* | `id PK`, `template_key TEXT UNIQUE NOT NULL` (`SALE_PENDING` \| `SALE_EFFECTIVE` \| `PAYMENT_REMINDER` \| `SALE_PARTIAL_CONFIRM`), `title`, `body`, `is_active`, `updated_at` | `UNIQUE(template_key)` |
| 4 | **`categories`** | *(Independiente)* | `id PK`, `uuid TEXT UNIQUE NOT NULL`, `name TEXT NOT NULL`, `is_deleted`, `deleted_at`, `created_at`, `updated_at`. Unicidad lógica de nombre entre activas (`is_deleted = 0`). | `idx_categories_active (is_deleted, name)` |
| 5 | **`purchases`** | `category_id → categories(id)` (`RESTRICT`) | `id PK`, `uuid TEXT UNIQUE NOT NULL`, `sequence_number INTEGER UNIQUE NOT NULL`, `name NOT NULL`, `purchase_date NOT NULL`, `status CHECK IN ('HABILITADA','COMPLETADA','ANULADA')`, `allows_partial_payments` (`0\|1`), `additional_expenses_cents >= 0`, `additional_expenses_note`, `notes`, `is_deleted`, `deleted_at`, `created_at`, `updated_at` | `idx_purchases_status (is_deleted, status)`, `idx_purchases_category (category_id)` |
| 6 | **`products`** | `purchase_id → purchases(id)` (`RESTRICT`)<br>`category_id → categories(id)` (`RESTRICT`) | `id PK`, `uuid TEXT UNIQUE NOT NULL`, `sku` *(opcional)*, `name NOT NULL`, `gender CHECK IN ('MUJER','HOMBRE','UNISEX')`, `size`, `color`, `brand`, `initial_qty > 0`, `cost_price_cents >= 0`, `sale_price_cents >= 0`, `is_public_catalog` (`0\|1`, default `1`), `image_path`, `notes`, `is_deleted`, `deleted_at`, `created_at`, `updated_at` | `idx_products_purchase (purchase_id, is_deleted)`, `idx_products_search (is_deleted, name)`, `idx_products_catalog (is_deleted, is_public_catalog)`, `idx_products_category (category_id)` |
| 7 | **`stock_adjustments`** | `purchase_id → purchases(id)` (`RESTRICT`)<br>`product_id → products(id)` (`RESTRICT`) | `id PK`, `uuid TEXT UNIQUE NOT NULL`, `adjustment_type CHECK IN ('USO_PROPIO','REGALO','MERMA_DANADO')`, `quantity > 0`, `unit_cost_snapshot_cents >= 0`, `reason`, `adjustment_date NOT NULL`, `is_deleted`, `deleted_at`, `created_at`, `updated_at` *(Regla: `purchase_id` siempre igual al de `product_id`)* | `idx_stock_adj_product (product_id, is_deleted)`, `idx_stock_adj_purchase (purchase_id, is_deleted)` |
| 8 | **`customers`** | *(Independiente)* | `id PK`, `uuid TEXT UNIQUE NOT NULL`, `name TEXT NOT NULL`, `phone_country_code`, `phone_number`, `email` *(opcional)*, `address`, `notes`, `is_deleted`, `deleted_at`, `created_at`, `updated_at` | `idx_customers_name (is_deleted, name)`, `idx_customers_phone (phone_number)`, `idx_customers_email (email)` |
| 9 | **`sales`** | `customer_id → customers(id)` (`RESTRICT`) | `id PK`, `uuid TEXT UNIQUE NOT NULL`, `sale_code TEXT UNIQUE NOT NULL`, `channel CHECK IN ('ADMIN_LOCAL','WEB_STORE')` *(default `'ADMIN_LOCAL'`)*, `sale_date NOT NULL`, `status CHECK IN ('PENDIENTE','EN_ABONOS','EFECTIVA','CANCELADA')`, `delivery_status CHECK IN ('POR_ENTREGAR','ENTREGADO')`, `delivered_at`, `is_installment` (`0\|1`), `next_payment_date`, `payment_method_summary` (`EFECTIVO` \| `TRANSFERENCIA` \| `MIXTO` \| `POR_DEFINIR`), `order_discount_type` (`NONE` \| `FIXED` \| `PERCENT`), `order_discount_value`, `products_subtotal_cents >= 0`, `discount_total_cents >= 0`, `products_net_total_cents >= 0`, `shipping_fee_cents >= 0`, `grand_total_cents >= 0`, `paid_amount_cents >= 0`, `balance_due_cents >= 0`, `notes`, `confirmed_at`, `cancellation_reason`, `cancelled_at`, `created_at`, `updated_at` *(Nota: las anulaciones usan `status = 'CANCELADA'`, no `is_deleted`, para permanecer consultables en el filtro Canceladas)* | `idx_sales_status (status, sale_date)`, `idx_sales_delivery (delivery_status, status)`, `idx_sales_next_pay (status, next_payment_date)`, `idx_sales_customer (customer_id)`, `idx_sales_channel (channel)` |
| 10 | **`sale_items`** | `sale_id → sales(id)` (`RESTRICT`)<br>`purchase_id → purchases(id)` (`RESTRICT`)<br>`product_id → products(id)` (`RESTRICT`) | `id PK`, `uuid TEXT UNIQUE NOT NULL`, `quantity > 0`, `unit_cost_snapshot_cents >= 0`, `original_unit_price_cents >= 0`, `final_unit_price_cents >= 0`, `item_discount_cents >= 0`, `prorated_order_discount_cents >= 0`, `net_line_total_cents >= 0`, `line_profit_cents` *(puede ser negativo si se vendió bajo costo con advertencia)* | `idx_sale_items_sale (sale_id)`, `idx_sale_items_purchase (purchase_id)`, `idx_sale_items_product (product_id)` |
| 11 | **`sale_payments`** | `sale_id → sales(id)` (`RESTRICT`)<br>`bank_account_id → bank_accounts(id)` (`SET NULL`, opcional) | `id PK`, `uuid TEXT UNIQUE NOT NULL`, `payment_date NOT NULL`, `amount_cents > 0`, `payment_method CHECK IN ('EFECTIVO','TRANSFERENCIA')`, `receipt_image_path` *(obligatorio en lógica cuando `TRANSFERENCIA`)*, `notes`, `is_deleted`, `deleted_at`, `created_at`, `updated_at` | `idx_sale_payments_sale (sale_id, is_deleted)`, `idx_sale_payments_date (payment_date, is_deleted)` |

### 5.4. Invariantes Contables (Reglas que la BD + Repositorios Garantizan Siempre)
1. **Stock disponible exacto:** Para todo producto, `stock_disponible = initial_qty - SUM(sale_items.quantity donde sales.status IN ('PENDIENTE','EN_ABONOS','EFECTIVA')) - SUM(stock_adjustments.quantity donde is_deleted = 0) >= 0`.
2. **Coherencia de totales de venta:** `products_net_total_cents = products_subtotal_cents - discount_total_cents`, `grand_total_cents = products_net_total_cents + shipping_fee_cents`, y `balance_due_cents = grand_total_cents - paid_amount_cents`.
3. **Fuente única de cobros:** `sales.paid_amount_cents` siempre coincide con `SUM(sale_payments.amount_cents)` activos de esa venta; al llegar a `paid_amount_cents == grand_total_cents`, el estado pasa automáticamente a `EFECTIVA`.
4. **Aislamiento de envío y prorrateo multi-compra:** `shipping_fee_cents` nunca se suma a `line_profit_cents` ni a los ingresos de mercadería de ninguna compra. Si una venta mezcla varias compras y está `EN_ABONOS`, los abonos cobrados en el Dashboard de cada compra se atribuyen proporcionalmente a `SUM(sale_items.net_line_total_cents de esa compra) / sales.products_net_total_cents`.
5. **Protección de historial:** `unit_cost_snapshot_cents` en `sale_items` y `stock_adjustments` congela el costo al momento de la operación para que los reportes históricos nunca se distorsionen.

---

## 6. Navegación Principal Adaptativa (5 Secciones)

- **En Móvil Vertical (`< 600dp`):** Barra inferior (`NavigationBar`).
- **En Móvil Horizontal y Tablet (`>= 600dp`):** Barra lateral izquierda (`NavigationRail` compacto o extendido en `>= 900dp`) con layouts responsivos en 2+ columnas y vistas Maestro-Detalle.

Las 5 secciones principales son:

1. **Inicio:** Resumen del día, botón Modo Privacidad (👁️), accesos rápidos (`+ Nueva Venta`, `+ Nueva Compra`, **Catálogo**), Agenda de cobros de hoy/vencidos (abonos), **Pedidos por entregar**, ventas pendientes y compras habilitadas.
2. **Compras:** Listado de compras, botón `+ Nueva Compra`, acceso rápido a **Catálogo de disponibles**, detalle de stock (con duplicación, carga en serie y salidas sin venta), gastos adicionales, abonos habilitados, reportes PDF/CSV y ventas de cada compra.
3. **Ventas:** Listado con filtros (`Pendientes`, `En Abonos`, `Efectivas`, `Por entregar`, `Canceladas`), registro de abonos, subida/reemplazo de comprobantes, cambio de estado de entrega, nota de venta PNG/PDF, WhatsApp asistido y botón `+ Nueva Venta` con buscador multi-compra.
4. **Dashboard:** Selector superior de Compra Habilitada + KPIs financieros, recuperación de inversión, abonos cobrados/pendientes, salidas sin venta, avance de stock, gráficas y exportación de reporte PDF/CSV.
5. **Admin:** Perfil de empresa, Seguridad (PIN/Biometría/Recuperación/Privacidad), Cuentas bancarias, Categorías, Clientes, Plantillas WhatsApp, Temas pastel (Claro/Oscuro), **Papelera** y Backup (Manual y Automático).

---

## 7. Plan de Implementación por Fases y Tareas

> **Objetivo del plan:** Construir **CompraClara** de forma incremental en **Flutter**, de modo que al finalizar cada fase exista un avance concreto, estable y verificable en **Android**.

### Fase 0 — Inicialización del Proyecto y Base Arquitectónica ✅
- [x] **0.1.** Crear proyecto Flutter multiplataforma `compraclara` (habilitando **Android**, **iOS** y **Web** para validación visual con Playwright en viewports móvil y tablet, vertical y horizontal).
- [x] **0.2.** Configurar estructura de carpetas limpia por capas (`core/`, `data/`, `domain/`, `presentation/`) y gestión de estado reactiva (Riverpod).
- [x] **0.3.** Configurar permisos nativos en Android (cámara, galería/imágenes, biometría, notificaciones locales programadas, intents para WhatsApp y compartir archivos) y soporte explícito de **Móvil + Tablet en orientación Vertical y Horizontal** (`AndroidManifest.xml` e `Info.plist` sin bloqueo de orientación).
- [x] **0.4.** Crear utilidades base en `core/`: formateador de moneda `USD $` (con soporte de enmascaramiento para **Modo Privacidad 👁️**), formateador de fechas `dd-mm-AAAA`, manejo preciso de decimales/centavos y constantes de estado.
- [x] **0.5.** Implementar la base de datos local **SQLite** usando **`drift`** (soporte nativo SQLite en Android/iOS + SQLite WASM en Flutter Web para pruebas visuales con Playwright, con `PRAGMA foreign_keys = ON` y migraciones versionadas) con las **11 tablas** del modelo de datos (`business_config`, `bank_accounts`, `message_templates`, `categories`, `purchases`, `products`, `stock_adjustments`, `customers`, `sales`, `sale_items`, `sale_payments`).
- [x] **0.6.** Separar claramente los **datos iniciales mínimos de producción** (solo configuración vacía por defecto, categorías base editables y plantillas de mensaje base) del **Seeder de Data de Prueba (QA/Dev)** activado únicamente mediante bandera de compilación `--dart-define=SEED_DEMO_DATA=true` en modo desarrollo (garantizando que **jamás** viaje ni se ejecute en el APK/build móvil de instalación).
- [x] **0.7.** Implementar servicio local de archivos multimedia con **compresión automática de imágenes** (~1280px, JPEG ~80% → ~150–250 KB legibles) en `media/logo/`, `media/products/`, `media/receipts/`, `media/exports/` y `backups/auto/` usando rutas relativas portables.
- [x] **0.8.** Implementar **Splash Screen** y el **Shell de navegación adaptativa** de **5 secciones** (`NavigationBar` en móvil vertical `< 600dp`, `NavigationRail` en móvil horizontal/tablet `>= 600dp` y extendido en `>= 900dp`) + utilidades de breakpoints responsivos, y ejecutar la primera validación visual con **Playwright** en los 4 viewports (móvil/tablet × vertical/horizontal).
- **Criterio de verificación Fase 0:** La app compila en Android y Flutter Web, SQLite inicializa limpio sin data de prueba por defecto, y la validación visual en Playwright confirma layout limpio sin desbordamientos en móvil y tablet (vertical y horizontal) y cero errores de consola.

---

### Fase 1 — Sistema de Temas Pastel (8 Temas), Seguridad y Módulo de Administración ✅
- [x] **1.1.** Diseñar e implementar el motor de temas reactivo: modos `Claro`, `Oscuro` y `Sistema`.
- [x] **1.2.** Implementar las **4 paletas pastel en Modo Claro** (*Rosa Polvo, Lavanda Suave, Menta Salvia, Durazno Crema*) y las **4 paletas pastel en Modo Oscuro** (*Rosa Nocturno, Lavanda Nocturna, Menta Nocturna, Durazno Nocturno*) garantizando contraste WCAG AA.
- [x] **1.3.** Crear pantalla **Apariencia y Temas** con vista previa en tiempo real y persistencia en `business_config`.
- [x] **1.4.** Crear flujo de **Onboarding / Configuración Inicial Única** al primer inicio en el dispositivo (nombre de empresa, logo, país/prefijo **Ecuador `+593`** por defecto, teléfono, tema inicial y botón opcional para restaurar desde Backup `.zip`), marcando `onboarding_completed = 1` al finalizar.
- [x] **1.5.** Implementar **Seguridad y Privacidad**: pantalla de configuración en Admin + pantalla de desbloqueo con **PIN local (4–6 dígitos)** almacenado con hash seguro, **recuperación local de PIN** (pregunta secreta + código de recuperación de 8 dígitos), **Biometría** (`local_auth`), auto-bloqueo configurable (`Inmediato`, `1 min`, `5 min`) y toggle global de **Modo Privacidad (ocultar montos 👁️)**.
- [x] **1.6.** Crear pantalla **Perfil de la Empresa** (edición posterior desde Admin): nombre, carga de logo desde cámara/galería (comprimido automáticamente), país y teléfono del negocio con código de país, dirección, redes sociales y mensaje de agradecimiento.
- [x] **1.7.** Crear pantalla **Gestión de Categorías**: listar, crear, editar y eliminar lógicamente categorías.
- [x] **1.8.** Crear pantalla **Cuentas Bancarias**: CRUD con borrado lógico, selección de cuenta principal y botón rápido de copiar datos para transferencias.
- [x] **1.9.** Crear pantalla **Directorio de Clientes**: listar, buscar, crear, editar y eliminar lógicamente clientes (nombre obligatorio; teléfono con prefijo por defecto del país configurado, dirección y notas opcionales).
- [x] **1.10.** Crear pantalla **Plantillas y Notificaciones WhatsApp**: editor de plantillas con variables dinámicas (`{negocio}`, `{cliente}`, `{detalle}`, `{descuento}`, `{envio}`, `{total}`, `{abonado}`, `{saldo}`, `{fecha_cobro}`, `{datos_bancarios}`) + sección maquetada informativa para futura integración con *WhatsApp Business Cloud API*.
- [x] **1.11.** Crear pantalla **Papelera (Restauración de Eliminados Lógicos)** en Admin agrupada por entidad (Compras, Productos, Categorías, Clientes, Cuentas bancarias) con restauración segura y recálculo de inversión cuando aplique.
- **Criterio de verificación Fase 1:** Cambiar entre los 8 temas pastel en vivo, completar el Onboarding inicial único, activar/probar bloqueo por PIN y Modo Privacidad 👁️, configurar logo/datos de empresa, cuentas bancarias y categorías, y validar visualmente con Playwright.

---

### Fase 2 — Módulo de Compras e Inventario de Productos ✅
- [x] **2.1.** Implementar repositorio y casos de uso de **Compras** (múltiples compras `HABILITADAS` en simultáneo, correlativo automático, cálculo reactivo de inversión y unidades).
- [x] **2.2.** Crear formulario **Nueva / Editar Compra**: selector de categoría del catálogo, generación automática editable del nombre `COMPRA <N> - <CATEGORÍA> [dd-mm-AAAA]`, fecha, interruptor **`Permite abonos parciales / pago por partes`** (`allows_partial_payments`), notas y campos opcionales de **Gastos Adicionales** (`additional_expenses` y `additional_expenses_note`).
- [x] **2.3.** Implementar pantalla **Listado de Compras**: buscador, filtros por estado (`HABILITADA`, `COMPLETADA`, `ANULADA`) y categoría, tarjetas con inversión desglosada, resumen de unidades (vendidas/reservadas/disponibles) y barra de progreso.
- [x] **2.4.** Implementar cambios de estado de Compra (`HABILITADA` ↔ `COMPLETADA`, y `ANULADA` con validación de integridad).
- [x] **2.5.** Implementar pantalla **Detalle de Compra**: cabecera con resumen financiero rápido + pestañas de **Productos / Stock** y **Ventas de esta compra**.
- [x] **2.6.** Crear formulario **Nuevo / Editar Producto** dentro de una compra: nombre, categoría (heredada por defecto), género (`Mujer` / `Hombre` / `Unisex`), cantidad inicial (por defecto `1`), precio de compra, precio de venta, talla, color, marca, `sku`, `is_public_catalog` (default `1`), notas, foto local comprimida (cámara/galería), botón **`Guardar y agregar otro`** (carga en serie) y acción **`Duplicar producto`** desde el listado.
- [x] **2.7.** Implementar cálculo en tiempo real de `stock_disponible = cantidad_inicial - vendidas_efectivas - reservadas (PENDIENTE y EN_ABONOS) - salidas_sin_venta`, permitiendo editar `cantidad_inicial` solo si `nueva_cantidad >= (vendidas + reservadas + salidas_sin_venta)` con recálculo automático de inversión.
- [x] **2.8.** Implementar registro de **Salidas sin venta (`stock_adjustments`)** por `USO_PROPIO`, `REGALO` o `MERMA_DANADO` (descuenta stock sin contar como venta ni reducir la inversión real).
- [x] **2.9.** Implementar regla estricta de **eliminación lógica de producto**:
  - Si tiene ventas asociadas (`PENDIENTE`, `EN_ABONOS` o `EFECTIVA`): bloquear eliminación y mostrar diálogo informativo indicando las ventas asociadas con acceso directo para ir a anularlas primero.
  - Si no tiene ventas: marcar `is_deleted = 1` y recalcular automáticamente la inversión en mercadería, la inversión total y el total de unidades de la compra (restaurable desde Papelera).
- [x] **2.10.** Implementar **Módulo / Sección de Catálogos (Productos Disponibles)** + **Compartir producto individual por WhatsApp**:
  - Filtros por compra(s) habilitada(s), categoría, género o selección manual (solo `stock_disponible > 0`).
  - Generación de **Catálogo PDF profesional** con logo, nombre del negocio, WhatsApp, fotos, tallas/colores y **precio de venta** (nunca costo) + compartir directo por WhatsApp.
- **Criterio de verificación Fase 2:** Crear compras con categorías y gastos adicionales, cargar productos en serie/duplicados, registrar una salida por uso propio/merma, probar edición válida/inválida de stock, bloqueo de borrado en vendidos, generar un **Catálogo PDF de disponibles** y validar todo visualmente con Playwright.

---

### Fase 3 — Módulo de Ventas Multi-Compra, Comprobantes y WhatsApp ✅
- [x] **3.1.** Implementar buscador rápido multi-compra de productos disponibles en todas las compras `HABILITADAS` (filtro por nombre, compra, categoría, talla y color; muestra compra de origen y stock disponible en vivo).
- [x] **3.2.** Implementar pantalla **Nueva / Editar Venta (Carrito Multi-Compra)**:
  - Agregar múltiples productos de una o varias compras, validando que la cantidad no exceda el stock disponible.
  - Permitir modificar el precio unitario por producto y aplicar descuento por ítem o descuento general (`$` o `%`) con prorrateo exacto entre ítems, mostrando **advertencia visual** si un ítem queda por debajo de su precio de compra.
  - Permitir **editar ventas en estado `PENDIENTE`** (ajustando reservas de stock atómicamente) y **bloquear edición en ventas `EFECTIVA`**.
  - Campo dedicado y separado para **Valor de envío a domicilio** (`shipping_fee`).
  - Desglose siempre visible: *Subtotal productos*, *Descuento*, *Subtotal neto productos*, *Valor de envío (adicional)* y *Total a pagar*.
  - Selector / creación rápida de **Cliente** (`nombre` obligatorio; teléfono con prefijo del país configurado).
- [x] **3.3.** Implementar **Abonos Parciales / Pago por Partes** y **Notificaciones Locales de Cobro**:
  - Habilitar switch **"Pago por partes / Abonos"** solo cuando los productos del carrito pertenecen a compras con `allows_partial_payments = 1`.
  - Exigir `next_payment_date` obligatoria mientras `balance_due > 0`, programar notificación local en el celular (`flutter_local_notifications`) para ese día y permitir registrar abonos sucesivos en `sale_payments` (efectivo o transferencia con foto de comprobante) hasta completar el 100% y pasar automáticamente a `EFECTIVA`.
- [x] **3.4.** Implementar transacciones atómicas SQLite para estados de Venta, Entrega y Stock (`PENDIENTE`, `EN_ABONOS`, `EFECTIVA`, `CANCELADA` + `delivery_status` [`POR_ENTREGAR` | `ENTREGADO`]):
  - Guardar como `PENDIENTE` / `EN_ABONOS`: descuenta/reserva stock inmediatamente.
  - Pasar a `EFECTIVA`: pago único en `EFECTIVO`, pago único por `TRANSFERENCIA` con comprobante comprimido, o al saldar el 100% de abonos.
  - Permitir **reemplazar la foto del comprobante** (si se subió una imagen equivocada) y cambiar **`delivery_status`** (`POR_ENTREGAR` ↔ `ENTREGADO`) sin desbloquear edición de montos/ítems.
  - Anular a `CANCELADA` (en cualquier estado activo): confirmación con **motivo opcional**, anulando lógicamente también los `sale_payments` asociados y mostrando aviso claro del **monto total ya abonado/cobrado**, devolviendo stock a cada producto/compra y cancelando notificaciones de cobro pendientes.
- [x] **3.5.** Implementar pantalla **Listado y Detalle de Ventas**: filtros por estado (`Pendientes`, `En Abonos`, `Efectivas`, `Por entregar`, `Canceladas`), buscador por cliente/código, historial de abonos por venta, visor a pantalla completa con zoom para comprobantes (con botón de reemplazar foto), switch de entrega y acciones rápidas (registrar abono, subir comprobante, cobrar por WhatsApp, anular, compartir).
- [x] **3.6.** Implementar **Generador de Comprobante / Nota de Venta Visual (PNG y PDF)**: diseño limpio con logo de la empresa, datos del cliente, tabla de productos, descuentos, **envío aparte**, detalle de abonos/saldo si aplica, total, sello/etiqueta de estado (`PENDIENTE` / `EN ABONOS` con datos bancarios opcionales o `PAGADO / EFECTIVA`) y compartir directo al sistema/WhatsApp.
- [x] **3.7.** Implementar **Servicio de Notificaciones WhatsApp (Arquitectura en 2 Fases)**:
  - Contrato desacoplado `WhatsAppNotificationService`.
  - Implementación activa `AssistedWhatsAppService`: arma mensajes de pedido, confirmación y **recordatorio de cobro de abono (`PAYMENT_REMINDER`)** desde las plantillas configuradas y abre WhatsApp / WhatsApp Business en 1 toque (`wa.me` / Intent) al chat del cliente, más opción de compartir la nota PNG/PDF.
  - Stub documentado `WhatsAppCloudApiService` preparado para automatización en actualizaciones futuras.
- **Criterio de verificación Fase 3:** Probar venta normal multi-compra + venta en abonos (solo en compra habilitada, validando bloqueo en compras sin abonos), verificar notificación/agenda de fecha de cobro, abono final a `EFECTIVA`, nota PNG/PDF, WhatsApp asistido y anulación con devolución de stock.

---

### Fase 4 — Pantalla de Inicio (Home), Dashboard Dinámico y Reportes de Compra ✅
- [x] **4.1.** Implementar **Pantalla de Inicio (Home)**: cabecera con saludo, logo y botón **Modo Privacidad (👁️)**, acciones rápidas (`+ Nueva Venta`, `+ Nueva Compra`, **Catálogo**), resumen del día, **Agenda de Cobros (Hoy y Vencidos)** con botón directo de WhatsApp asistido y registrar abono, **Pedidos por Entregar**, pendientes por confirmar, aviso de respaldo y tarjetas de compras habilitadas.
- [x] **4.2.** Implementar queries agregadas optimizadas en SQLite filtradas por `purchase_id` (y opción secundaria para compras `COMPLETADAS` o vista consolidada).
- [x] **4.3.** Crear selector superior de **Compra Habilitada** en Dashboard + tarjetas de KPIs financieros (respetando Modo Privacidad 👁️):
  - Inversión total (desglosada en *Mercadería* + *Gastos adicionales*).
  - Ventas efectivas de productos (excluyendo envíos).
  - Ganancia bruta de productos (`$` y `%` margen) y Ganancia neta real descontando gastos adicionales.
  - **Recuperación de inversión (Punto de equilibrio):** porcentaje recuperado y monto faltante o ganancia libre superada.
  - **Abonos cobrados en caja** y **Saldo pendiente por cobrar** (`PENDIENTE` + `EN_ABONOS`).
  - **Salidas sin venta** (`Uso propio / Regalo / Merma` — unidades y costo absorbido).
  - Tarjeta independiente de **Envíos a domicilio** (separados de ganancias).
  - Valor del inventario restante (al costo y a precio de venta proyectado).
- [x] **4.4.** Implementar visualizaciones y gráficas offline (`fl_chart`):
  - Avance de inventario (`Vendidas efectivas` / `Reservadas` / `Disponibles` y `%` liquidación).
  - Desglose por método de pago (`Efectivo` vs. `Transferencia`).
  - Desglose por género (`Mujer` / `Hombre` / `Unisex`) y categoría.
- [x] **4.5.** Implementar **Exportación de Reporte de Compra (PDF y CSV/Excel)** accesible desde el Detalle de Compra y desde el Dashboard, con resumen financiero, tabla de inventario y listado de ventas.
- **Criterio de verificación Fase 4:** Validar pantalla de Inicio, Agenda de Cobros, KPIs/gráficas del Dashboard al centavo (incluyendo abonos, descuentos multi-compra, envíos y gastos adicionales) y abrir los archivos PDF y CSV exportados.

---

### Fase 5 — Backup Local (Manual y Automático), Pruebas y Build Android ✅ *(APK pendiente de instalar JDK local)*
- [x] **5.1.** Implementar pantalla **Backup y Restauración** dentro de Administración con sección manual y sección de **Respaldo Automático Configurable**.
- [x] **5.2.** Implementar **Exportar Backup Manual `.zip`**: sincronizar SQLite, empaquetar DB + carpeta `media/` completa + `manifest.json` (versión de esquema, fecha, checksum/conteo) en `CompraClara_Backup_dd-mm-AAAA_HHmm.zip` y ofrecer guardar localmente o compartir.
- [x] **5.3.** Implementar **Respaldo Automático Programable**: selector de frecuencia (`Desactivado`, `Diario`, `Cada 3 días`, `Semanal`, `Quincenal`, `Mensual`), generación automática de copias locales rotativas (últimos 5 respaldos en `backups/auto/`) y notificación local + banner en Inicio al vencer el período para recordar exportar copia externa.
- [x] **5.4.** Implementar **Importar / Restaurar Backup `.zip`** (accesible desde Admin y desde el Onboarding inicial): selector de archivo, validación de integridad y versión de esquema, respaldo automático preventivo del estado actual antes de sobrescribir, restauración de DB + imágenes y recarga limpia del estado global.
- [x] **5.5.** Escribir pruebas unitarias de lógica crítica (cálculo de stock, salidas sin venta `stock_adjustments`, abonos parciales y transición a `EFECTIVA`, prorrateo de descuentos multi-compra, recálculo de inversión tras borrado lógico, bloqueo de borrado de productos con ventas y cálculos del Dashboard).
- [x] **5.6.** Pulido final de UX: ícono de aplicación CompraClara, splash screen, estados vacíos amigables, validaciones de formularios y verificación visual con Playwright en los **4 viewports (móvil/tablet × vertical/horizontal)**, los **8 temas pastel (claro/oscuro)** y Modo Privacidad.
- [ ] **5.7.** Compilar **APK release limpio** (`flutter build apk --release`, sin `SEED_DEMO_DATA`) y probar en dispositivo físico Android en modo avión *(requiere instalar OpenJDK 17/21 en el equipo Linux: `sudo apt install openjdk-17-jdk`)*.
- **Criterio de verificación Fase 5:** APK instalado en Android, flujo completo probado sin internet (incluyendo bloqueo PIN/huella, notificaciones de cobro de abonos, respaldo automático y exportación/restauración `.zip`), verificando que la app instalada inicia **100% limpia y sin data de prueba**.

---

## 8. Protocolo Obligatorio de QA Visual (Playwright) y Política de Data de Prueba

### 8.1. Ciclo de Validación Visual con Playwright en cada Tarea
En **cada tarea/implementación** que introduzca o modifique pantallas, componentes, temas o flujos de usuario se ejecutará obligatoriamente el siguiente ciclo de calidad antes de marcar la tarea como completada:

1. **Levantar vista en Flutter Web (4 viewports responsivos):** Ejecutar la app en servidor local (`flutter run -d web-server` o build web local) usando **SQLite WASM (`drift`)** y probar con **Playwright** en los 4 formatos obligatorios:
   - **Móvil Vertical:** `390×844`
   - **Móvil Horizontal:** `844×390`
   - **Tablet Vertical:** `768×1024`
   - **Tablet Horizontal:** `1024×768`
2. **Inspección visual con Playwright:** Navegar por las pantallas y estados afectados, tomar capturas de pantalla (`browser_take_screenshot`) en los viewports correspondientes (modo claro y modo oscuro) y revisar mensajes de consola del navegador.
3. **Checklist visual obligatorio:**
   - Layout adaptativo correcto (`NavigationBar` en móvil vertical, `NavigationRail` y grillas/maestro-detalle en horizontal y tablet), alineación, espaciado y jerarquía visual limpia.
   - Cero desbordamientos horizontales o verticales (`RenderFlex overflow`) al rotar o abrir formularios/modales, y cero textos recortados.
   - Contraste legible en textos, etiquetas de estado (`Pendiente`, `En Abonos`, `Efectiva`, `Cancelada`, `Por entregar`, `Entregado`) y montos en `USD $` en los temas pastel claros y oscuros.
   - Modales, formularios, desgloses de envío/descuentos, tablas y gráficas del Dashboard correctamente encuadrados.
   - Cero errores en consola.
4. **Ciclo corregir → volver a probar:** Si se detecta cualquier defecto visual o funcional, **se corrige inmediatamente y se vuelve a ejecutar la validación en Playwright** repitiendo el ciclo hasta verificar que todo se vea y funcione perfecto.
5. **Verificación nativa Android:** Adicionalmente, las capacidades exclusivas de móvil (compilación APK, permisos de cámara/galería, Intent de WhatsApp, SQLite nativo en archivo y exportación/importación `.zip`) se validan sobre Android.

### 8.2. Regla Estricta sobre Data de Prueba (No debe viajar al Móvil)
- **Propósito:** Disponer de un set realista de datos de prueba (compras de ropa/belleza, productos, clientes, ventas pendientes y efectivas, comprobantes simulados) para probar visualmente cada módulo, el Dashboard y los 8 temas pastel durante el desarrollo y QA con Playwright.
- **Aislamiento total del build móvil de instalación:**
  - El código de generación de data de prueba (`dev_seeder`) se activa **únicamente** cuando se compila explícitamente con `--dart-define=SEED_DEMO_DATA=true` en entorno de desarrollo/QA (además resguardado por `kDebugMode` / flag de compilación en tiempo de build para *tree-shaking* en release).
  - Ningún archivo, imagen o fixture de prueba se registra en los `assets` del build de producción (`pubspec.yaml` limpio de datos demo).
  - Todo build móvil destinado a instalación (`flutter build apk --release` / `flutter build appbundle`) **siempre** se compila con `SEED_DEMO_DATA=false` (valor por defecto), garantizando que al instalar **CompraClara** en un celular el aplicativo llegue **completamente limpio, sin ninguna compra, producto, cliente ni venta de prueba**.


