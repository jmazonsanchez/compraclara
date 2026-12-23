# Compra Clara

![Versión](https://img.shields.io/badge/Versi%C3%B3n-v1.5.0%20(Build%208)-0095C8)
![Flutter](https://img.shields.io/badge/Flutter-3.50%2B-02569B?logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-3.14%2B-0175C2?logo=dart&logoColor=white)
![SQLite](https://img.shields.io/badge/SQLite-Drift%20(12%20tablas%20%7C%20v3)-003B57?logo=sqlite&logoColor=white)
![Offline-First](https://img.shields.io/badge/Arquitectura-100%25%20Offline--First-00B88A)
![Moneda](https://img.shields.io/badge/Moneda-USD%20(%24)-6F59A8)
![Plataformas](https://img.shields.io/badge/Plataformas-Android%20%7C%20iOS%20%7C%20Web-F2543B)

**Compra Clara** es una aplicación multiplataforma **100% local (offline-first)** construida con **Flutter + SQLite (`drift`)** para la administración integral de negocios de **ropa y accesorios de belleza** organizados por **ingresos de stock (lotes de mercadería)**.

Controla cada ingreso de stock desde que inviertes hasta que vendes la última unidad: gestiona múltiples fotos por producto, catálogo PDF visual en gran formato, ventas multi-stock, **hasta 6 diferidos/abonos con fechas y montos exactos**, plantillas editables de WhatsApp con datos bancarios, ganancias netas y proyectadas al centavo, y respaldos `.zip` portables — todo dentro de tu dispositivo, sin depender de internet ni suscripciones.

---

## Descarga Directa (Android APK)

- **Última versión (descarga directa sin `.zip`):** [GitHub Releases](https://github.com/jmazonsanchez/compraclara/releases/latest)
- Firmada con **llave Release persistente** para permitir actualizaciones directas encima de versiones anteriores (`v1.2.0+`) **sin conflicto de paquetes y sin perder datos**.

---

## Tabla de Contenidos

1. [¿Por qué Compra Clara?](#1-por-qué-compra-clara)
2. [Módulos y Funcionalidades](#2-módulos-y-funcionalidades)
3. [Reglas de Negocio y Contabilidad Exacta](#3-reglas-de-negocio-y-contabilidad-exacta)
4. [Diseño Responsivo, Navegación y 8 Temas Pastel](#4-diseño-responsivo-navegación-y-8-temas-pastel)
5. [Arquitectura y Estructura del Proyecto](#5-arquitectura-y-estructura-del-proyecto)
6. [Base de Datos SQLite (12 Tablas, 24 Índices y Migración v2)](#6-base-de-datos-sqlite-12-tablas-24-índices-y-migración-v2)
7. [Seguridad, Privacidad y Respaldos `.zip`](#7-seguridad-privacidad-y-respaldos-zip)
8. [Instalación, Pruebas y CI/CD en GitHub Actions](#8-instalación-pruebas-y-cicd-en-github-actions)
9. [Política de Data de Prueba (Cero Fugas a Producción)](#9-política-de-data-de-prueba-cero-fugas-a-producción)
10. [Historial de Versiones y Escalabilidad Futura](#10-historial-de-versiones-y-escalabilidad-futura)

---

## 1. ¿Por qué Compra Clara?

A diferencia de sistemas de inventario tradicionales que mezclan toda la mercadería en un solo bolsón, **Compra Clara** está diseñada para el ciclo real de emprendimientos de moda y belleza:

- Registras un ingreso de stock: `STOCK 1 - BLUSAS [13-12-2026]` (ej. 55 prendas + gastos adicionales opcionales como flete o embalaje).
- Cargas tus productos rápidamente en serie (`Guardar y otro` o `Duplicar producto`) con **hasta 10 fotografías por producto** y formulario a pantalla completa optimizado para móvil.
- Vendes productos combinando **uno o varios ingresos de stock habilitados** en un mismo pedido, al contado o en **hasta 6 diferidos con fechas y montos exactos**.
- Consultas en el **Dashboard por ingreso de stock** cuánto invertiste, tu **Punto de Equilibrio**, tu **Ganancia Total Aproximada al vender todo el stock**, el **porcentaje ganado (`% ganado`)** y qué mercadería falta por liquidar.
- **Formato regional nativo:** Moneda **USD (`$`)**, fechas **`dd-mm-AAAA`**, prefijo telefónico por defecto **Ecuador (`+593`)** con normalización automática del cero inicial para WhatsApp (`099...` → `59399...`) y soporte de coma o punto decimal (`12,50` o `12.50`).

---

## 2. Módulos y Funcionalidades

### Bienvenida y Configuración Inicial (Onboarding en 2 pasos)
- **Paso 1 — Pantalla de Bienvenida:** presentación visual con el logo oficial de **Compra Clara**, resumen de ventajas clave, botón **`Comenzar`** y acceso rápido **`¿Ya tienes respaldo? Importar .zip`**.
- **Paso 2 — Identidad del Negocio (una sola vez):** logo personalizado, nombre del negocio, país/prefijo WhatsApp (`Ecuador +593`), teléfono, dirección, redes sociales y elección inicial de tema pastel.

### Inicio (Home)
- Cabecera con logo del negocio (con caché en memoria para **0 ms de parpadeo** al navegar entre módulos) + interruptor global de **Modo Privacidad (`👁️`)**.
- Accesos directos en 1 toque: **`Nueva Venta`**, **`Nuevo Stock`** y **`Catálogo PDF`**.
- KPIs del día: *Ventas efectivas hoy* (solo productos, sin envíos), *Cobros recibidos hoy* (pagos únicos y abonos) y *Total por cobrar*.
- **Agenda de Cobros (Hoy y Vencidos)** para seguimiento de diferidos y abonos.
- **Pedidos por Entregar** con acceso directo a cada venta.
- Resumen rápido de **Ingresos de Stock Habilitados** con barra de avance y aviso inteligente de respaldo.

### Stock e Inventario por Lote
- Nomenclatura correlativa automática: `STOCK <N> - <CATEGORÍA> [dd-mm-AAAA]`.
- Campo opcional de **Gastos adicionales de compra de stock** (flete, embalaje, courier) con detalle y notas.
- Switch por stock: **`Permite abonos parciales / pago por partes`**.
- Estados: `HABILITADA`, `COMPLETADA` y `ANULADA` (autocompletado al vender/ajustar la última unidad y reapertura automática si se anula una venta o se añade stock).
- **Gestión de productos optimizada para móvil:**
  - Formulario a **pantalla completa en móvil** (y diálogo amplio en tablet/escritorio) con campos cómodos de máximo 2 por fila y barra inferior fija (`Guardar y otro` / `Guardar`).
  - **Múltiples fotos por producto (hasta 10 fotos):** selección de foto de **Portada**, eliminación individual, galería deslizable con zoom a pantalla completa (`InteractiveViewer`) y persistencia real en **IndexedDB** en Web + archivos locales en móvil.
  - Atributos completos: categoría, género (`Mujer` / `Hombre` / `Unisex`), cantidad, costo de compra, precio de venta, talla, color, marca, SKU, notas, visibilidad en catálogo y `Duplicar producto`.
- **Salidas sin venta (`stock_adjustments`):** `Uso propio`, `Regalo` o `Merma / Dañado`.
- **Eliminación lógica segura:** bloquea borrar productos o stocks con ventas activas, mostrando enlace directo a las ventas relacionadas; si no tienen ventas, envía a Papelera y recalcula la inversión.

### Catálogo de Productos Disponibles (PDF Gran Formato + WhatsApp)
- Lista únicamente productos con `stock_disponible > 0` y visibles en catálogo.
- Vista en pantalla con **tira horizontal de todas las fotos** por producto y visor a pantalla completa con zoom.
- Filtros por ingreso de stock habilitado, género y selección manual, más chips para mostrar/ocultar talla/color y stock disponible.
- **Catálogo PDF formato Celular 9:16 (tipo Historia) 100% offline:** **título obligatorio** (usado automáticamente como nombre del archivo `.pdf`), portada personalizable, **1 producto protagonista por pantalla sin zoom** con foto principal gigante + tira de fotos extra (hasta 10 fotos), diseño gráfico de fondo sutil tomado del tema pastel activo, badge automático `Última unidad` / `Últimas 2 u.`, **botón clicable `Pedir por WhatsApp`** por producto, **publicación directa a canal/grupo de Telegram** (PDF o producto individual con álbum de fotos) y contraportada de cierre. Fuentes Unicode empaquetadas (`NotoSans-Regular` / `NotoSans-Bold`).
- **Privacidad comercial:** jamás expone costos de compra, solo precios de venta.
- **Compartir producto individual:** adjunta todas las fotos del producto junto con descripción y precio listo para WhatsApp.

### Ventas Multi-Stock, Diferidos (hasta 6 cuotas) y Nota de Venta
- **Buscador rápido multi-stock:** agrega en un mismo carrito productos de distintos ingresos de stock `HABILITADOS`.
- **Negociación y descuentos:** modifica el precio unitario por ítem o aplica descuentos por ítem o globales (`$` o `%`) con prorrateo exacto al centavo entre stocks.
- **Advertencia visual bajo costo:** alerta clara con pérdida estimada si el precio negociado cae debajo del costo.
- **Envío a domicilio separado:** campo independiente siempre desglosado aparte y jamás mezclado en ganancias de productos.
- **Cliente rápido (`+ Nuevo`)** directamente dentro de Nueva Venta.
- **Reserva instantánea de stock** desde estado `Pendiente` y `En Abonos`.
- **Cronograma de Diferidos / Abonos (1 a 6 cuotas):**
  - El switch `Pago por partes / Diferidos` se habilita si todos los stocks del carrito permiten abonos.
  - Permite definir **hasta 6 diferidos**, cada uno con su **Fecha de cobro (`dd-mm-AAAA`)** y **Monto (`$`)**, más botón **`Dividir igual`** para repartir el total exacto sin perder centavos.
  - **Validación estricta en tiempo real:** muestra si la suma cuadra exacto o cuánto falta/sobra y **bloquea el guardado** si la suma de todos los diferidos no es igual al total de la venta.
- **Separación clara de responsabilidades:** desde **Ventas** gestionas edición (en `Pendiente`), entrega (`Por Entregar` ↔ `Entregado`), **WhatsApp** filtrado a plantillas de *Ventas*, **Notas de Venta (PNG y PDF A5)** y anulación con devolución atómica de stock.

### Cobros Pendientes (Módulo Independiente)
- Lista centralizada de **todos los cobros pendientes** (tanto diferidos/abonos como ventas de pago único en estado `PENDIENTE`), mostrando **1 fila por venta** ordenada automáticamente por **fecha de cobro más cercana** (vencidos → hoy → próximos).
- Cada fila muestra **nombre del cliente**, **valor pendiente** (con próxima cuota cuando aplica), **fecha de cobro** con badge de urgencia (`Vencido`, `Cobrar hoy`, `Mañana` / `En X días`) y botón rápido de **WhatsApp**.
- Incluye **badge de urgencias** en la barra de navegación, resumen superior de **Total pendiente por cobrar**, buscador y filtros (`Todos`, `Vencidos y Hoy`, `Diferidos`, `Pago único`).
- Al tocar un cobro se abre el detalle completo de la compra en modo **Cobros**: botones exclusivos para **`Registrar abono` / `Confirmar pago`**, cobro directo por cuota en el cronograma, reemplazo de comprobantes de transferencia y botón **WhatsApp** filtrado a las plantillas asignadas a **Cobros** (o *Ambos*).

### Dashboard Ejecutivo (General y Por Stock)
- **Dos modos claros:** **`General`** por defecto (visión consolidada de todos los stocks activos, con opción *Incluir completados*) y **`Por Stock`** (detalle por lote individual + exportación **PDF** y **CSV/Excel**).
- **4 KPIs esenciales en grilla 2×2:** *Ventas Efectivas*, *Ganancia Neta* (con badge `% ganado` y meta aprox.), *Por Cobrar* (acceso directo a Cobros con alerta de vencidos) e *Inversión Total* (con unidades disponibles).
- **Avance Financiero compacto:** barras de *Recuperación de inversión (%)* y *Ganancia lograda vs. proyectada (%)*.
- **4 gráficas visuales 100% offline (`fl_chart`):**
  1. **Evolución de Ventas vs. Cobros** (con selector **`7d`**, **`30d`**, **`3m`** por defecto y **`6m`**).
  2. **Comparativa por Stock** (Invertido vs. Ventas vs. Ganancia neta por lote, con acceso directo a cada stock; y *Balance del Stock* en vista individual).
  3. **Salud de Cobros y Caja** (donut con `% cobrado` al centro: Efectivo, Transferencia, Al día y Vencido).
  4. **Avance de Inventario** (donut con `% vendido` al centro: Vendidas, Reservadas, Disponibles y Salidas).
- **Desglose detallado desplegable** (cerrado por defecto para mantener la pantalla limpia) con métricas secundarias, distribución por género y exportación de reportes.

### Administración
- **Perfil de la Empresa:** logo, nombre, país/prefijo WhatsApp, teléfono, dirección, redes sociales y mensaje de agradecimiento.
- **Apariencia y Temas Pastel:** modo Claro / Oscuro / Auto + 8 temas pastel.
- **Seguridad y Privacidad:** PIN, biometría, auto-bloqueo, recuperación local y Modo Privacidad.
- **Categorías**, **Cuentas Bancarias** (con cuenta `Principal` y `Copiar datos`), **Directorio de Clientes**.
- **Plantillas y WhatsApp:** creación de **plantillas personalizadas (`+ Nueva`)**, edición y eliminación segura, con **selector de módulo (`Ventas`, `Cobros` o `Ambos`)** para filtrar automáticamente el botón de WhatsApp en cada pantalla, **20 variables dinámicas** y arquitectura lista para WhatsApp Cloud API (Fase 2).
- **Acceso rápido desde el encabezado:** el botón de **Administración (`⚙️`)** está disponible siempre en la barra superior, manteniendo 5 pestañas limpias en la barra inferior (`Inicio`, `Stock`, `Ventas`, `Cobros`, `Dashboard`).
- **Telegram (Bot, Canal y Chat Asistido):** configuración guiada de `@BotFather` (Bot Token cifrado en `flutter_secure_storage`), **autodetección automática de `Chat ID`**, botón `Probar conexión`, envío directo de **backups `.zip`** a Telegram (manual y automático), publicación de **Catálogo PDF y álbumes de productos** al canal/grupo, **alertas automáticas de ventas/abonos**, **resumen diario** desde Inicio y **Telegram Asistido (`t.me`)** para clientes desde Detalle de Venta.
- **Papelera:** restauración segura de registros eliminados lógicamente.
- **Backup Manual y Automático:** exportación/importación `.zip` y copias rotativas locales.
- **Acerca de:** muestra logo oficial, versión y número de compilación (`v1.4.0 · Build 7`), plataforma actual, almacenamiento offline y botón para copiar la información de versión.

---

## 3. Reglas de Negocio y Contabilidad Exacta

**Todos los montos monetarios se almacenan y calculan en enteros de centavos (`*_cents`)** para evitar errores de punto flotante:

| Concepto | Fórmula / Regla |
| :--- | :--- |
| **Stock disponible** | `initial_qty - vendidas_efectivas - reservadas (PENDIENTE + EN_ABONOS) - salidas_sin_venta` |
| **Inversión total de stock** | `Σ(initial_qty × cost_price_cents activos) + additional_expenses_cents` |
| **Ventas efectivas** | `Σ(net_line_total_cents en ventas EFECTIVAS)` *(excluye `shipping_fee_cents`)* |
| **Ganancia bruta productos** | `Σ(net_line_total_cents - quantity × unit_cost_snapshot_cents)` |
| **Ganancia neta real** | `Ganancia bruta productos - additional_expenses_cents` |
| **Ganancia total aprox. (todo el stock)** | `(Ventas efectivas + Reservas netas + Stock disponible a precio venta) - Inversión total` |
| **Porcentaje ganado (`% ganado`)** | `(Ganancia neta real / Ganancia total aproximada) × 100` *(0% mientras ganancia neta ≤ 0)* |
| **Validación de diferidos** | `1 ≤ cuotas ≤ 6` y `Σ(monto_cuota_cents) == grand_total_cents` (cuadre exacto al centavo) |
| **Prorrateo multi-stock** | `MoneyMath.prorateDiscountCents(...)` reparte descuentos globales sin perder ni 1 ¢ |
| **Envío a domicilio** | Siempre aislado en `sales.shipping_fee_cents`; nunca entra en ganancias de mercadería |

---

## 4. Diseño Responsivo, Navegación y 8 Temas Pastel

### Adaptabilidad Móvil y Tablet (Vertical y Horizontal)

| Ancho de pantalla | Navegación | Patrón de pantallas |
| :--- | :--- | :--- |
| **Compacto (`< 600dp`)** — Móvil vertical | `NavigationBar` inferior | Listas en 1 columna, formularios de producto a pantalla completa, detalles en ruta dedicada |
| **Mediano (`600dp – 839dp`)** — Móvil horizontal / Tablet vertical | `NavigationRail` compacto lateral | Grillas de 2 columnas y formularios adaptativos |
| **Expandido (`≥ 840dp`)** — Tablet horizontal | `NavigationRail` extendido lateral | **Master-Detail** en Stock, Ventas y Admin; 2 columnas en Nueva Venta; hasta 4 columnas en Dashboard (`≥ 1140dp`) |

### Navegación Segura con Botón/Gesto Atrás (Android)
- Dentro de una sub-pantalla de cualquier módulo → regresa al **módulo**.
- En la raíz de *Stock*, *Ventas*, *Dashboard* o *Admin* → regresa a **Inicio**.
- En **Inicio** → muestra el diálogo **`¿Salir de Compra Clara?`** (**Quedarse** / **Salir**) para evitar cierres accidentales.

### Catálogo de Temas Pastel (Material 3)

| Paleta | Modo Claro | Modo Oscuro | Estilo |
| :--- | :--- | :--- | :--- |
| `pastel_rose` | **Rosa Polvo** | **Rosa Nocturno** | Suave y elegante para moda y belleza |
| `pastel_lavender` | **Lavanda Suave** | **Lavanda Nocturna** | Sofisticado, sereno y contemporáneo |
| `pastel_mint` | **Menta Salvia** | **Menta Nocturna** | Fresco, claro y enfocado en finanzas |
| `pastel_peach` | **Durazno Crema** | **Durazno Nocturno** | Cálido, acogedor y estilo boutique |

---

## 5. Arquitectura y Estructura del Proyecto

Arquitectura limpia en capas con **Riverpod 3** y **Drift (SQLite)**:

```text
compraclara/
├── .github/workflows/
│   └── build-android.yml           # CI/CD: analyze, test, firma Release persistente y Release APK directo
├── assets/
│   ├── fonts/                      # NotoSans-Regular.ttf y NotoSans-Bold.ttf (PDFs Unicode offline)
│   └── images/app_logo.png         # Logo oficial Compra Clara (512×512)
├── lib/
│   ├── main.dart                   # Punto de entrada con ProviderScope
│   ├── app.dart                    # CompraClaraApp, auto-bloqueo y LockScreen global
│   ├── core/
│   │   ├── config/                 # app_env.dart (aislamiento estricto de SEED_DEMO_DATA)
│   │   ├── constants/              # app_constants.dart (versión, enums, límites), countries.dart
│   │   ├── services/               # backup, catalog_pdf, receipt_and_report, pdf_font_loader,
│   │   │                           # security, whatsapp, local_notification, media_storage (IO / Web IndexedDB)
│   │   └── utils/                  # currency_formatter, date_formatter, money_math, product_images_codec, responsive
│   ├── data/
│   │   ├── database/               # tables.dart, app_database.dart (schema v2 + migración), app_database.g.dart
│   │   │   └── seed/               # production_seed.dart (mínimo) y dev_demo_seeder.dart (solo QA)
│   │   ├── providers/              # app_providers.dart (Riverpod 3)
│   │   └── repositories/           # admin_repository, inventory_repository, sales_repository
│   ├── domain/
│   │   └── models/                 # inventory_models.dart, sales_models.dart
│   └── presentation/
│       ├── splash/                 # SplashScreen
│       ├── onboarding/             # Bienvenida + Configuración única inicial + restaurar backup .zip
│       ├── security/               # LockScreen (PIN, biometría y recuperación local)
│       ├── shell/                  # AdaptiveShell (NavigationBar / NavigationRail + PopScope jerárquico)
│       ├── home/                   # HomeScreen (Inicio, agenda de cobros y entregas)
│       ├── purchases/              # PurchasesScreen, PurchaseDetailView, Purchase/Product dialogs (multi-foto)
│       ├── catalog/                # CatalogBuilderScreen (Catálogo PDF gran formato)
│       ├── sales/                  # SalesScreen, SaleFormScreen (hasta 6 diferidos), SaleDetailView
│       ├── dashboard/              # DashboardScreen (KPIs, equilibrio, ganancia aprox., % ganado, fl_chart)
│       ├── admin/                  # AdminHub + 10 pantallas (incluye Acerca de y Papelera)
│       ├── theme/                  # AppTheme y 8 paletas pastel
│       └── widgets/                # CompanyLogoAvatar (con caché en memoria sin parpadeo)
├── test/
│   ├── widget_test.dart                      # Utilidades, compresión, BD limpia y FKs
│   ├── phase1_admin_and_security_test.dart   # PIN/SHA-256, recuperación, 8 temas, Admin y Papelera
│   ├── phase2_to_5_business_logic_test.dart  # Contabilidad multi-stock, abonos, PDF/CSV y Backup .zip
│   ├── phase_widgets_responsive_qa_test.dart # 76 renders responsivos sin overflow
│   ├── edge_cases_and_regression_test.dart   # Autocompletado, bloqueos, LockScreen global, PDFs español
│   ├── catalog_pdf_multi_image_test.dart     # Catálogo PDF con múltiples fotos en formato grande
│   ├── installments_backup_upgrade_test.dart # 1–6 diferidos exactos, plantilla WS compromiso y backup .zip
│   └── dashboard_profit_projection_test.dart # Ganancia total aprox. al vender todo el stock y % ganado
├── web/                            # sqlite3.wasm, drift_worker.js e iconos PWA
├── android/ & ios/                 # Proyectos nativos (Android Adaptive Icon + Auto Backup + Release Signing)
└── PROMPT_MAESTRO.md               # Especificación funcional, BD y plan maestro completo
```

---

## 6. Base de Datos SQLite (12 Tablas, 24 Índices y Migración v3)

- Motor: **SQLite** vía **Drift 2.36** (`schemaVersion = 3`) con `PRAGMA foreign_keys = ON`, `PRAGMA journal_mode = WAL` en dispositivos nativos y **migración automática `v1 → v2 → v3`** sin pérdida de datos al actualizar.
- Integridad referencial estricta (`ON DELETE RESTRICT`) + restricciones `CHECK` + **24 índices**.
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
    sales ||--o{ sale_installments : "programa"
    bank_accounts ||--o{ sale_payments : "recibe"
    message_templates {
        int id PK
        string template_key UK
        string title
        string body
        string target_module
    }
```

| # | Tabla | Propósito |
| :-: | :--- | :--- |
| 1 | `business_config` | Configuración única del negocio (`id = 1`), tema, privacidad, seguridad y backup |
| 2 | `bank_accounts` | Cuentas bancarias del negocio para transferencias |
| 3 | `message_templates` | Plantillas base y personalizadas para WhatsApp asistido filtradas por módulo (`VENTAS`, `COBROS`, `AMBOS`) |
| 4 | `categories` | Categorías de ingresos de stock y productos |
| 5 | `purchases` | Ingresos de stock / lotes con gastos adicionales y permiso de diferidos |
| 6 | `products` | Productos del lote con costos, precios de venta, atributos y múltiples fotos (JSON) |
| 7 | `stock_adjustments` | Salidas sin venta (`USO_PROPIO`, `REGALO`, `MERMA_DANADO`) |
| 8 | `customers` | Directorio de clientes con teléfono normalizado |
| 9 | `sales` | Encabezado de ventas multi-stock, descuentos, envío aparte y entrega |
| 10 | `sale_items` | Líneas de venta con snapshot de costo, precio negociado y prorrateo |
| 11 | `sale_payments` | Fuente única de pagos/abonos con método, banco y foto de comprobante |
| 12 | `sale_installments` | Cronograma de diferidos comprometidos (1 a 6 cuotas con fecha, monto y estado) |

---

## 7. Seguridad, Privacidad y Respaldos `.zip`

### Seguridad Local
- **PIN (4 a 6 dígitos):** hash **SHA-256 + salt aleatorio** en `flutter_secure_storage`.
- **Overlay global (`LockScreen`):** protege toda la aplicación al iniciar o volver del segundo plano (`Inmediato`, `1 minuto`, `5 minutos`).
- **Recuperación 100% offline:** pregunta/respuesta secreta o código de recuperación de 8 dígitos (`XXXX-XXXX`).
- **Biometría:** huella digital / Face ID vía `local_auth`.
- **Modo Privacidad (`👁️`):** oculta montos en USD (`$••••`) para mostrar pantallas frente a clientes.

### Respaldos `.zip` Portables y Android Auto Backup
- **Formato de archivo:**
  - Manual: `CompraClara_v1.2.2_MANUAL_dd-MM-yyyy-HH-mm-ss.zip` (ej. `CompraClara_v1.2.2_MANUAL_13-12-2026-13-20-45.zip`).
  - Automático: `CompraClara_v1.2.2_AUTO_dd-MM-yyyy-HH-mm-ss.zip`.
- **Contenido:** `manifest.json`, `database_snapshot.json` (las 12 tablas completas, compatible hacia atrás con respaldos `v1`) y toda la carpeta `media/` (logo, todas las fotos de productos y comprobantes).
- **Respaldo automático rotativo:** configurable (`Desactivado`, `Diario`, `Cada 3 días`, `Semanal`, `Quincenal`, `Mensual`), conserva las últimas 5 copias locales.
- **Restauración segura:** crea respaldo preventivo (`PRE_RESTORE_*.zip`) antes de sobrescribir y desactiva el bloqueo PIN si se restaura en un dispositivo nuevo sin PIN local.
- **Android Auto Backup:** `android:allowBackup="true"` con reglas XML (`backup_rules.xml` y `data_extraction_rules.xml`) para conservar base de datos, archivos y preferencias.

---

## 8. Instalación, Pruebas y CI/CD en GitHub Actions

### Requisitos Previos
- **Flutter SDK** `3.50+` / **Dart** `3.14+`
- **Android SDK** + **OpenJDK 21 LTS** para compilar `.apk` Android

### Comandos Locales
```bash
# Instalar dependencias
flutter pub get

# Regenerar código Drift (solo si modificas tables.dart)
dart run build_runner build --delete-conflicting-outputs

# Análisis estático y suite completa de pruebas (28 pruebas)
flutter analyze
flutter test

# Compilar APK release limpio
flutter build apk --release
```

### Compilación y Publicación Automática (GitHub Actions)
El workflow [build-android.yml](.github/workflows/build-android.yml) corre automáticamente en cada `push` a `main`, tag `v*` o ejecución manual:
1. Lee versión y build directamente desde `pubspec.yaml`.
2. Configura la **llave de firma Release persistente** desde **GitHub Secrets** cifrados (nunca expuestos en el repo) para garantizar actualizaciones in-place sin conflicto de paquetes.
3. Ejecuta `flutter analyze` y todas las pruebas automatizadas (`flutter test`).
4. Compila un único APK universal limpio (`CompraClara-v<versión>.apk`) sin datos de prueba y lo publica directamente en **[GitHub Releases](https://github.com/jmazonsanchez/compraclara/releases/latest)** listo para descargar en 1 clic (sin `.zip`).

---

## 9. Política de Data de Prueba (Cero Fugas a Producción)

La semilla de demostración (`DevDemoSeeder`) está blindada por doble candado en `lib/core/config/app_env.dart`:

```dart
static const bool seedDemoData = !kReleaseMode &&
    bool.fromEnvironment('SEED_DEMO_DATA', defaultValue: false);
```

- En **cualquier build normal o `--release`**: `seedDemoData` es `false` y la app inicia **100% limpia** en la pantalla de Bienvenida → Configuración de negocio (`Ecuador +593`), únicamente con las categorías y plantillas base (`ProductionSeed`).
- Solo para pruebas locales con datos ficticios se pasa explícitamente:
  ```bash
  flutter run --dart-define=SEED_DEMO_DATA=true
  ```

---

## 10. Historial de Versiones y Escalabilidad Futura

- **`v1.0.0` (Build 1):** Implementación completa Fases 0–5 (SQLite Drift, 8 temas pastel, seguridad PIN/biometría, inventario, ventas multi-compra, Dashboard `fl_chart`, reportes PDF/CSV y Backup `.zip`).
- **`v1.1.0` (Build 2):** Pantalla de Bienvenida + flujo a Identidad, terminología **Stock**, **múltiples fotos por producto** con persistencia **IndexedDB** en Web, **Catálogo PDF gran formato** con todas las fotos, modal editable de **WhatsApp** con datos bancarios completos, apartado **Admin → Acerca de** y publicación de un único `.apk` directo en GitHub Releases.
- **`v1.2.0` (Build 3):** **Firma Release Android persistente** + Android Auto Backup (actualizaciones futuras sin pérdida de datos), migración SQLite `v1 → v2` con tabla `sale_installments` (**hasta 6 diferidos** con fecha, monto exacto y plantilla WhatsApp de compromiso), formato de backup `CompraClara_vX.Y.Z_MANUAL/AUTO_dd-MM-yyyy-HH-mm-ss.zip` y formulario de producto optimizado a pantalla completa en móvil.
- **`v1.2.1` (Build 4):** Nuevo logo oficial de **Compra Clara** con **Android Adaptive Icon** (y todos los tamaños iOS/Web) + caché en memoria del logo del negocio para eliminar parpadeos al cambiar de módulo.
- **`v1.2.2` (Build 5):** Dashboard con **Ganancia Total Aproximada al vender todo el stock** + **`% ganado`** con barra visual, y **navegación Atrás jerárquica** (Sub-pantalla → Módulo → Inicio → Confirmación de salida).
- **`v1.3.0` (Build 6):** Rediseño completo del **Catálogo PDF en formato Celular 9:16 (tipo Historia)** con portada/contraportada, diseño de fondo gráfico suave sincronizado al tema pastel activo, badge `Última unidad` y enlaces clicables **`Pedir por WhatsApp`** en cada producto.
- **`v1.4.0` (Build 7):** **Título obligatorio del catálogo** (usado como nombre del archivo `.pdf`) e **integración completa con Telegram** (módulo *Admin → Telegram* con Bot Token cifrado, autodetección de Chat ID y prueba de conexión; backups `.zip` directos a Telegram; publicación de Catálogo PDF y productos al canal; alertas automáticas de ventas/abonos + resumen diario; y chat asistido `t.me` para clientes).
- **`v1.5.0` (Build 8):** Nuevo **módulo independiente de Cobros** (lista de todos los cobros pendientes —diferidos y pago único— con 1 fila por venta ordenada por fecha más cercana, semáforo de urgencia, badge en barra y acceso directo desde Inicio), separación estricta de acciones (**cobro/abonos solo en Cobros**, **Nota PNG/PDF solo en Ventas**), **Administración movida al encabezado superior**, **plantillas WhatsApp con creación personalizada y selector de módulo (`Ventas`, `Cobros`, `Ambos`)** sobre migración SQLite `v2 → v3`, y **rediseño completo del Dashboard ejecutivo** con vista **General** (todos los stocks) + **Por Stock**, 4 KPIs esenciales, 4 gráficas offline (`Ventas vs. Cobros` con rango `3m` por defecto, `Comparativa por Stock`, `Salud de Cobros y Caja` y `Avance de Inventario`) y desglose financiero desplegable.
- **Evolución futura (ya preparada en BD y arquitectura):**
  - **WhatsApp Cloud API (Fase 2):** interfaz `WhatsAppNotificationService` + stub `WhatsAppCloudApiService` ya desacoplados.
  - **Portal Web / Tienda de Clientes (Punto de Venta Web):** esquema preparado con `uuid`, `channel` (`ADMIN_LOCAL` / `WEB_STORE`), `is_public_catalog`, `sync_status` y `external_id`.

---

> Documentación técnica y funcional completa disponible en [PROMPT_MAESTRO.md](PROMPT_MAESTRO.md).
