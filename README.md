# CompraClara

![Flutter](https://img.shields.io/badge/Flutter-3.50%2B-02569B?logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-3.14%2B-0175C2?logo=dart&logoColor=white)
![SQLite](https://img.shields.io/badge/SQLite-Drift%20(11%20tablas)-003B57?logo=sqlite&logoColor=white)
![Offline-First](https://img.shields.io/badge/Arquitectura-100%25%20Offline--First-357A6B)
![Moneda](https://img.shields.io/badge/Moneda-USD%20(%24)-6F59A8)
![Plataformas](https://img.shields.io/badge/Plataformas-Android%20%7C%20iOS%20%7C%20Web%20QA-B85472)

**CompraClara** es una aplicación móvil multiplataforma **100% local (offline-first)** construida con **Flutter + SQLite (`drift`)** para la administración integral de negocios de **ropa y accesorios de belleza** organizados por **compras (lotes de mercadería)**.

Controla cada compra desde que inviertes hasta que vendes la última unidad: gestiona stock en vivo, catálogo PDF para clientes, ventas multi-compra, abonos parciales con recordatorios, comprobantes de transferencia, ganancias netas exactas al centavo y respaldos `.zip` portables — todo dentro de tu propio dispositivo, sin depender de internet ni suscripciones.

---

## Tabla de Contenidos

1. [¿Por qué CompraClara?](#1-por-qué-compraclara)
2. [Módulos y Funcionalidades](#2-módulos-y-funcionalidades)
3. [Reglas de Negocio y Contabilidad Exacta](#3-reglas-de-negocio-y-contabilidad-exacta)
4. [Diseño Responsivo y 8 Temas Pastel](#4-diseño-responsivo-y-8-temas-pastel)
5. [Arquitectura y Estructura del Proyecto](#5-arquitectura-y-estructura-del-proyecto)
6. [Base de Datos SQLite (11 Tablas y 23 Índices)](#6-base-de-datos-sqlite-11-tablas-y-23-índices)
7. [Seguridad, Privacidad y Respaldos `.zip`](#7-seguridad-privacidad-y-respaldos-zip)
8. [Instalación, Pruebas y Compilación](#8-instalación-pruebas-y-compilación)
9. [Política de Data de Prueba (Cero Fugas a Producción)](#9-política-de-data-de-prueba-cero-fugas-a-producción)
10. [Estado del Proyecto y Escalabilidad Futura](#10-estado-del-proyecto-y-escalabilidad-futura)

---

## 1. ¿Por qué CompraClara?

A diferencia de los sistemas de inventario tradicionales que mezclan toda la mercadería en un solo bolsón, **CompraClara** está pensada para el ciclo real de emprendimientos de moda y belleza:

- Adquieres un lote de mercadería: `COMPRA 1 - BLUSAS [12-12-2026]` (ej. 55 prendas + flete opcional).
- Cargas los productos rápidamente en serie (`Guardar y agregar otro` o `Duplicar producto` para tallas/colores).
- Vendes productos combinando **una o varias compras habilitadas** en un mismo pedido.
- Consultas en el **Dashboard por compra** exactamente cuánto invertiste, cuánto recuperaste (**Punto de Equilibrio**), cuál es tu **ganancia neta real**, qué clientes te deben abonos y qué stock te falta por liquidar.
- **Formato regional nativo:** Moneda **USD (`$`)**, fechas **`dd-mm-AAAA`**, prefijo telefónico por defecto **Ecuador (`+593`)** con normalización automática del cero inicial para WhatsApp (`099...` → `59399...`) y soporte de coma o punto decimal (`12,50` o `12.50`).

---

## 2. Módulos y Funcionalidades

### Inicio (Home)
- Saludo personalizado con logo y nombre de tu negocio + interruptor global de **Modo Privacidad (`👁️`)**.
- Accesos directos en 1 toque: **`Nueva Venta`**, **`Nueva Compra`** y **`Catálogo PDF`**.
- KPIs del día: *Ventas efectivas hoy* (solo productos, sin envíos), *Cobros recibidos hoy* (pagos únicos y abonos) y *Total por cobrar*.
- **Agenda de Cobros (Hoy y Vencidos)** para seguimiento de abonos parciales.
- **Pedidos por Entregar** con acceso directo a la ficha de cada venta.
- Resumen rápido de **Compras Habilitadas** con barra de avance de ventas y aviso inteligente de respaldo local cuando corresponde.

### Compras e Inventario por Lote
- Nomenclatura correlativa automática: `COMPRA <N> - <CATEGORÍA> [dd-mm-AAAA]`.
- Campo opcional de **Gastos adicionales de la compra** (ej. flete, embalaje, courier proveedor) con detalle y notas.
- Switch por compra: **`Permite abonos parciales / pago por partes`**.
- Estados de compra: `HABILITADA`, `COMPLETADA` y `ANULADA` (con autocompletado al vender/ajustar la última unidad y reapertura automática si se anula una venta o se agrega stock).
- **Gestión de productos:** foto comprimida localmente (`≤ 1280px` JPEG), categoría, género (`Mujer` / `Hombre` / `Unisex`), cantidad inicial, costo de compra, precio de venta, talla, color, marca, SKU, notas, visibilidad en catálogo (`Visible en Catálogo de disponibles`), **`Guardar y agregar otro`** y **`Duplicar producto`**.
- **Salidas sin venta (`stock_adjustments`):** `Uso propio`, `Regalo` o `Merma / Dañado` (descuentan stock sin falsear ventas y mantienen su costo absorbido en la inversión).
- **Eliminación lógica segura:** bloquea eliminar productos o compras con ventas activas, mostrando enlace directo a las ventas relacionadas; si no tienen ventas, mueve a Papelera y recalcula la inversión automáticamente.

### Catálogo de Productos Disponibles (PDF + WhatsApp)
- Lista únicamente productos con `stock_disponible > 0` y visibles en catálogo.
- Filtros por compra habilitada, género y selección manual mediante checkboxes, más opciones para mostrar/ocultar talla/color y stock disponible.
- **Generación de Catálogo PDF 100% offline** con logo, nombre del negocio, WhatsApp, redes sociales y fuentes Unicode empaquetadas (`NotoSans-Regular` / `NotoSans-Bold`) para renderizar tildes y `ñ` sin internet.
- **Regla de privacidad comercial:** jamás muestra precios de costo de compra, solo precios de venta.
- Botón para **compartir producto individual** (foto + texto listo para WhatsApp).

### Ventas Multi-Compra, Abonos y Comprobantes
- **Buscador rápido multi-compra:** agrega en un mismo carrito productos de distintas compras `HABILITADAS`.
- **Negociación y descuentos:** modifica el precio unitario por ítem o aplica descuentos por ítem o globales (`$` o `%`) con prorrateo exacto al centavo entre compras.
- **Advertencia visual bajo costo:** alerta clara si el precio negociado queda por debajo del costo de compra, calculando la pérdida estimada.
- **Envío a domicilio separado:** campo independiente (`Valor de envío a domicilio`) siempre desglosado aparte y jamás mezclado en las ganancias de productos.
- **Cliente rápido (`+ Nuevo`)** directamente dentro de Nueva Venta con selección inmediata en el formulario.
- **Reserva instantánea de stock** desde estado `Pendiente` y `En Abonos`.
- **Abonos parciales condicionales:** el switch `Pago por partes / Abonos` solo se habilita si **todas** las compras del carrito permiten abonos; exige próxima fecha de cobro, programa notificación local (`flutter_local_notifications`) y habilita cobro asistido por WhatsApp.
- **Pagos efectivos y comprobantes:** Efectivo o Transferencia (exige foto de comprobante comprimida, visible a pantalla completa con zoom y reemplazable sin anular la venta).
- **Estado de entrega independiente (`Por Entregar` ↔ `Entregado`)** desacoplado del estado de pago.
- **Notas de Venta visuales (PNG y PDF multipágina A5)** con logo, tabla de productos, desglose separado de envío, abonos/saldo y datos bancarios cuando hay saldo pendiente.
- **Edición y Anulación:** permite editar ventas en estado `Pendiente`; anular una venta (en cualquier estado activo) solicita motivo opcional, advierte montos ya cobrados, anula pagos asociados, devuelve el stock atómicamente y cancela recordatorios.

### Dashboard Dinámico y Reportes
- Filtro por **Compra Habilitada** + opción **`Incluir completadas`** (con acceso directo incluso cuando todas las compras ya están completadas).
- **Barra de Recuperación de Inversión (Punto de Equilibrio):** porcentaje recuperado, monto faltante o utilidad libre acumulada sobre la inversión.
- **KPIs financieros completos:** Inversión Total (mercadería + gastos adicionales), Ventas Efectivas (sin envíos), Ganancia Neta Real y Bruta (`%` margen), Por Cobrar / Abonos en caja, Envíos Aparte, Stock Restante (al costo y proyectado a venta), Salidas sin venta y Efectivo vs. Transferencia.
- **Gráficas 100% offline (`fl_chart`):** donut de avance de inventario (`Vendidas`, `Reservadas`, `Salidas`, `Disponibles`), barras por método de pago y unidades vendidas por género.
- **Exportación de Cierre de Compra:** reporte completo en **PDF** (con fuentes Unicode offline) y **CSV/Excel** (UTF-8 con BOM).

### Administración
- **Perfil de la Empresa:** logo, nombre, país/prefijo WhatsApp, teléfono, dirección, redes sociales y mensaje de agradecimiento.
- **Apariencia y Temas Pastel:** modo Claro / Oscuro / Auto + 8 temas pastel con vista previa en vivo.
- **Seguridad y Privacidad:** PIN, biometría, auto-bloqueo, recuperación local y Modo Privacidad.
- **Categorías:** catálogo editable para clasificar compras y productos (con validación de duplicados).
- **Cuentas Bancarias:** múltiples cuentas con cuenta `Principal` y botón `Copiar datos` en 1 toque.
- **Directorio de Clientes:** búsqueda por nombre o teléfono, historial y CRUD con borrado lógico.
- **Plantillas y WhatsApp:** 4 plantillas editables con 10 variables dinámicas (`{negocio}`, `{cliente}`, `{detalle}`, `{descuento}`, `{envio}`, `{total}`, `{abonado}`, `{saldo}`, `{fecha_cobro}`, `{datos_bancarios}`) + arquitectura lista para WhatsApp Cloud API (Fase 2).
- **Papelera:** restauración segura de categorías, cuentas bancarias, clientes, compras y productos eliminados lógicamente.
- **Backup Manual y Automático:** exportación/importación `.zip` y copias rotativas locales.

---

## 3. Reglas de Negocio y Contabilidad Exacta

Para eliminar errores de redondeo en punto flotante (`double`), **todos los montos monetarios se almacenan y calculan en enteros de centavos (`*_cents`)**.

| Concepto | Fórmula / Regla |
| :--- | :--- |
| **Stock disponible** | `initial_qty - vendidas_efectivas - reservadas (PENDIENTE + EN_ABONOS) - salidas_sin_venta` |
| **Inversión total de compra** | `Σ(initial_qty × cost_price_cents de productos activos) + additional_expenses_cents` |
| **Ventas efectivas (compra)** | `Σ(net_line_total_cents de líneas en ventas EFECTIVAS)` *(excluye `shipping_fee_cents`)* |
| **Ganancia bruta productos** | `Σ(net_line_total_cents - quantity × unit_cost_snapshot_cents)` |
| **Ganancia neta real** | `Ganancia bruta productos - additional_expenses_cents` |
| **Prorrateo multi-compra** | `MoneyMath.prorateDiscountCents(...)` distribuye descuentos globales por proporción exacta y asigna el residuo de centavos sin perder ni 1 ¢ |
| **Envío a domicilio** | Siempre aislado en `sales.shipping_fee_cents`; nunca suma a ingresos ni ganancias de mercadería |
| **Bloqueo de edición de stock** | Solo permite cambiar `initial_qty` si `nueva_cantidad ≥ (vendidas + reservadas + salidas_sin_venta)` |

---

## 4. Diseño Responsivo y 8 Temas Pastel

### Adaptabilidad Móvil y Tablet (Vertical y Horizontal)

| Ancho de pantalla | Navegación | Patrón de pantallas |
| :--- | :--- | :--- |
| **Compacto (`< 600dp`)** — Móvil vertical | `NavigationBar` inferior | Listas en 1 columna, detalles en ruta dedicada |
| **Mediano (`600dp – 839dp`)** — Móvil horizontal / Tablet vertical | `NavigationRail` compacto lateral | Grillas de 2 columnas y formularios adaptativos |
| **Expandido (`≥ 840dp`)** — Tablet horizontal | `NavigationRail` extendido lateral | **Master-Detail** en Compras, Ventas y Admin; 2 columnas en Nueva Venta; hasta 4 columnas en Dashboard (`≥ 1140dp`) |

### Catálogo de Temas Pastel (Material 3)

| Paleta | Modo Claro | Modo Oscuro | Estilo |
| :--- | :--- | :--- | :--- |
| `pastel_rose` | **Rosa Polvo** | **Rosa Nocturno** | Suave y elegante para moda y belleza |
| `pastel_lavender` | **Lavanda Suave** | **Lavanda Nocturna** | Sofisticado, sereno y contemporáneo |
| `pastel_mint` | **Menta Salvia** | **Menta Nocturna** | Fresco, claro y enfocado en finanzas |
| `pastel_peach` | **Durazno Crema** | **Durazno Nocturno** | Cálido, acogedor y estilo boutique |

---

## 5. Arquitectura y Estructura del Proyecto

Arquitectura limpia en capas con **Riverpod 3** para estado reactivo y **Drift (SQLite)** para persistencia relacional local:

```text
compraclara/
├── assets/
│   └── fonts/                      # NotoSans-Regular.ttf y NotoSans-Bold.ttf (PDFs Unicode offline)
├── lib/
│   ├── main.dart                   # Punto de entrada con ProviderScope
│   ├── app.dart                    # CompraClaraApp, ciclo de vida auto-bloqueo y LockScreen global
│   ├── core/
│   │   ├── config/                 # app_env.dart (aislamiento estricto de SEED_DEMO_DATA)
│   │   ├── constants/              # app_constants.dart (enums/etiquetas), countries.dart
│   │   ├── services/               # backup, catalog_pdf, receipt_and_report, pdf_font_loader,
│   │   │                           # security, whatsapp, local_notification, media_storage (IO/Web)
│   │   └── utils/                  # currency_formatter, date_formatter, money_math, responsive
│   ├── data/
│   │   ├── database/               # tables.dart, app_database.dart, app_database.g.dart
│   │   │   └── seed/               # production_seed.dart (mínimo) y dev_demo_seeder.dart (solo QA)
│   │   ├── providers/              # app_providers.dart (Riverpod 3 Notifier/Stream/FutureProviders)
│   │   └── repositories/           # admin_repository, inventory_repository, sales_repository
│   ├── domain/
│   │   └── models/                 # inventory_models.dart, sales_models.dart
│   └── presentation/
│       ├── splash/                 # SplashScreen e inicialización
│       ├── onboarding/             # Configuración única inicial + restaurar backup .zip
│       ├── security/               # LockScreen (PIN, biometría y recuperación local)
│       ├── shell/                  # AdaptiveShell (NavigationBar / NavigationRail)
│       ├── home/                   # HomeScreen (Inicio, agenda de cobros y entregas)
│       ├── purchases/              # PurchasesScreen, PurchaseDetailView, Purchase/Product dialogs
│       ├── catalog/                # CatalogBuilderScreen (Catálogo de disponibles PDF)
│       ├── sales/                  # SalesScreen, SaleFormScreen, SaleDetailView
│       ├── dashboard/              # DashboardScreen (KPIs, punto de equilibrio, fl_chart, PDF/CSV)
│       ├── admin/                  # AdminHub + 9 pantallas de configuración y papelera
│       ├── theme/                  # AppTheme y 8 paletas pastel
│       └── widgets/                # CompanyLogoAvatar y componentes compartidos
├── test/
│   ├── widget_test.dart                      # Utilidades, compresión, BD limpia y FKs
│   ├── phase1_admin_and_security_test.dart   # PIN/SHA-256, recuperación, 8 temas, Admin y Papelera
│   ├── phase2_to_5_business_logic_test.dart  # Contabilidad multi-compra, abonos, PDF/CSV y Backup .zip
│   ├── phase_widgets_responsive_qa_test.dart # 18 pantallas × 4 viewports = 72 renders sin overflow
│   └── edge_cases_and_regression_test.dart   # Autocompletado, bloqueos, LockScreen global, PDFs español
├── web/                            # sqlite3.wasm y drift_worker.js para QA visual en Playwright
├── android/ & ios/                 # Proyectos nativos multiplataforma
└── PROMPT_MAESTRO.md               # Especificación funcional, BD y plan maestro completo
```

---

## 6. Base de Datos SQLite (11 Tablas y 23 Índices)

- Motor: **SQLite** vía **Drift 2.36** con `PRAGMA foreign_keys = ON` y `PRAGMA journal_mode = WAL` (en dispositivos nativos).
- Integridad referencial estricta (`ON DELETE RESTRICT`) + restricciones `CHECK` en estados y montos + **23 índices** para búsquedas rápidas.
- Preparada desde el día 1 para sincronización y futuro portal web (`uuid`, `channel`, `is_public_catalog`, `sync_status`, `external_id`).

```mermaid
erDiagram
    business_config {
        int id PK
        string company_name
        string theme_mode
        string theme_palette_id
        bool security_enabled
        int auto_backup_frequency_days
    }
    categories ||--o{ purchases : "clasifica"
    categories ||--o{ products : "categoriza"
    purchases ||--o{ products : "contiene"
    purchases ||--o{ stock_adjustments : "registra"
    products ||--o{ stock_adjustments : "descuenta"
    products ||--o{ sale_items : "se vende en"
    purchases ||--o{ sale_items : "origen"
    customers ||--o{ sales : "compra"
    sales ||--o{ sale_items : "detalla"
    sales ||--o{ sale_payments : "cobra"
    bank_accounts ||--o{ sale_payments : "recibe"
    message_templates {
        int id PK
        string template_key UK
        string title
        string body
    }
```

| # | Tabla | Propósito |
| :-: | :--- | :--- |
| 1 | `business_config` | Configuración única del negocio (`id = 1`), tema, privacidad, seguridad y backup |
| 2 | `bank_accounts` | Cuentas bancarias del negocio para transferencias |
| 3 | `message_templates` | Plantillas personalizables para WhatsApp asistido |
| 4 | `categories` | Categorías de compras y productos |
| 5 | `purchases` | Compras / lotes de mercadería con gastos adicionales y permiso de abonos |
| 6 | `products` | Productos del lote con costos, precios de venta, atributos y foto |
| 7 | `stock_adjustments` | Salidas sin venta (`USO_PROPIO`, `REGALO`, `MERMA_DANADO`) |
| 8 | `customers` | Directorio de clientes con teléfono normalizado |
| 9 | `sales` | Encabezado de ventas multi-compra, descuentos, envío aparte y entrega |
| 10 | `sale_items` | Líneas de venta con snapshot de costo, precio negociado y prorrateo |
| 11 | `sale_payments` | Fuente única de pagos/abonos con método, banco y foto de comprobante |

---

## 7. Seguridad, Privacidad y Respaldos `.zip`

### Seguridad Local
- **PIN (4 a 6 dígitos):** almacenado mediante **hash SHA-256 + salt aleatorio** en `flutter_secure_storage` (nunca en texto plano).
- **Overlay global (`LockScreen`):** cubre toda la aplicación (incluyendo rutas empujadas en móvil) al iniciar o al volver del segundo plano según el tiempo de auto-bloqueo configurado (`Inmediato`, `1 minuto`, `5 minutos`).
- **Recuperación 100% offline:** mediante pregunta/respuesta secreta o código de recuperación de 8 dígitos (`XXXX-XXXX`) generado una única vez.
- **Biometría:** soporte para huella digital / Face ID vía `local_auth` en dispositivos físicos.
- **Modo Privacidad (`👁️`):** oculta al instante todos los montos en USD (`$••••`) en toda la app para mostrar pantallas frente a clientes sin exponer costos ni ganancias.

### Respaldos `.zip` Portables
- **Contenido del paquete `CompraClara_Backup_dd-mm-AAAA_HHmm.zip`:**
  - `manifest.json` (identificador de app, versión de esquema, fecha y conteos).
  - `database_snapshot.json` (las 11 tablas completas en formato portable).
  - Carpeta `media/` completa (logo de la empresa, fotos de productos y comprobantes de transferencia).
- **Respaldo automático rotativo:** configurable (`Desactivado`, `Diario`, `Cada 3 días`, `Semanal`, `Quincenal`, `Mensual`), conserva estrictamente las **últimas 5 copias** locales en `backups/auto/`.
- **Restauración segura:** antes de sobrescribir crea automáticamente un respaldo preventivo (`PRE_RESTORE_*.zip`) y, si se restaura en un teléfono nuevo sin PIN local configurado, desactiva `security_enabled` para evitar bloqueos accidentales.

---

## 8. Instalación, Pruebas y Compilación

### Requisitos Previos
- **Flutter SDK** `3.50+` / **Dart** `3.14+`
- **Android SDK** + **OpenJDK 21 LTS** (requerido por Flutter 3.50 / AGP) para compilar `.apk` Android

### Instalación de Dependencias
```bash
flutter pub get
```

*(Opcional, solo si modificas tablas en `lib/data/database/tables.dart`)*:
```bash
dart run build_runner build --delete-conflicting-outputs
```

### Análisis Estático y Suite de Pruebas (23 Suites / 72 Renders Responsivos)
```bash
flutter analyze
flutter test
```

### Compilación Limpia de Producción (Android APK)
```bash
flutter build apk --release
```
El instalador limpio (sin datos de prueba) se genera en:
`build/app/outputs/flutter-apk/app-release.apk`

### Compilación Automática en GitHub Actions (CI/CD)
El workflow [build-android.yml](.github/workflows/build-android.yml) se ejecuta automáticamente en cada `push` a `main`, en tags `v*` o manualmente desde la pestaña **Actions** de GitHub:
1. Ejecuta `flutter analyze` y las **23 pruebas automatizadas** (`flutter test`).
2. Compila automáticamente los APKs limpios de producción (sin data de prueba):
   - **`CompraClara-arm64-v8a.apk`** (liviano, recomendado para celulares Android modernos).
   - **`CompraClara-universal.apk`** (compatible con cualquier dispositivo Android).
3. Sube ambos archivos como **Artifacts** descargables en **Actions** (y crea un **GitHub Release** automático al subir un tag como `v1.0.0`).

---

## 9. Política de Data de Prueba (Cero Fugas a Producción)

La semilla de demostración (`DevDemoSeeder`) está blindada por doble candado en `lib/core/config/app_env.dart`:

```dart
static const bool seedDemoData = !kReleaseMode &&
    bool.fromEnvironment('SEED_DEMO_DATA', defaultValue: false);
```

- En **cualquier build normal o `--release` (Android/iOS/Web)**: `seedDemoData` es `false` y la app inicia **100% limpia** en el Onboarding (`Ecuador +593`), únicamente con las categorías y plantillas base de producción (`ProductionSeed`).
- Solo para desarrollo o QA visual local con datos ficticios se pasa explícitamente:
  ```bash
  flutter run --dart-define=SEED_DEMO_DATA=true
  ```

---

## 10. Estado del Proyecto y Escalabilidad Futura

- [x] **Fase 0:** Arquitectura, SQLite Drift (11 tablas + 23 índices), utilidades financieras y shell responsivo.
- [x] **Fase 1:** Splash, Onboarding único, 8 temas pastel, seguridad global PIN/biometría/recuperación, Modo Privacidad y Administración completa + Papelera.
- [x] **Fase 2:** Compras por lote, productos en serie/duplicados, ajustes sin venta, bloqueo de borrado en vendidos y Catálogo PDF offline.
- [x] **Fase 3:** Ventas multi-compra, prorrateo de descuentos, envío separado, abonos parciales con recordatorios, comprobantes, notas PNG/PDF y WhatsApp asistido.
- [x] **Fase 4:** Pantalla de Inicio, Agenda de Cobros, Pedidos por Entregar, Dashboard dinámico con `fl_chart` y reportes PDF/CSV.
- [x] **Fase 5:** Backup `.zip` manual/automático rotativo, suite de 23 pruebas (72 renders responsivos) y auditoría E2E completa en Playwright.
- [x] **Tarea 5.7:** APK release limpio compilado (`build/app/outputs/flutter-apk/app-release.apk`, sin data de prueba) con OpenJDK 21 LTS, `FlutterFragmentActivity` y `coreLibraryDesugaring`.
- **Evolución futura (ya preparada en BD y arquitectura):**
  - **WhatsApp Cloud API (Fase 2):** interfaz `WhatsAppNotificationService` + stub `WhatsAppCloudApiService` ya desacoplados.
  - **Portal Web / Tienda de Clientes (Punto de Venta Web):** esquema preparado con `uuid`, `channel` (`ADMIN_LOCAL` / `WEB_STORE`), `is_public_catalog`, `sync_status` y `external_id`.

---

> Documentación técnica y funcional completa disponible en [PROMPT_MAESTRO.md](PROMPT_MAESTRO.md).
