# CompraClara

Aplicación móvil multiplataforma (Flutter + SQLite local / offline-first) para la administración integral de compras por lote, inventario, catálogo PDF, ventas multi-compra, abonos parciales, dashboard de ganancias y respaldos `.zip`.

## Características principales

- **100% local (offline-first):** SQLite con `drift` (11 tablas relacionadas con integridad referencial `ON DELETE RESTRICT`, montos en centavos USD `$` y fechas `dd-mm-AAAA`).
- **Organización por Compras (lotes):** Nomenclatura automática `COMPRA <N> - <CATEGORÍA> [dd-mm-AAAA]`, gastos adicionales opcionales, autocompletado al agotar stock, salidas sin venta (uso propio, regalo, merma) y bloqueo de borrado en productos con ventas activas.
- **Ventas Multi-Compra y Abonos:** Buscador rápido entre compras habilitadas, reserva inmediata de stock, descuentos por ítem o globales prorrateados al centavo, envío a domicilio desglosado aparte, abonos parciales condicionales con recordatorio local y WhatsApp asistido, notas de venta PNG/PDF y comprobantes de transferencia.
- **Catálogo de Disponibles PDF:** Generación 100% offline con fuentes Unicode (`NotoSans`), solo precios de venta (nunca costos) y compartido rápido.
- **Inicio y Dashboard Analítico:** KPIs del día, agenda de cobros, pedidos por entregar, punto de equilibrio, gráficas offline (`fl_chart`) y exportación PDF/CSV.
- **Seguridad, Privacidad y Respaldos:** Bloqueo global por PIN (SHA-256 + salt) + recuperación local + biometría, Modo Privacidad (`👁️`), 8 temas pastel (4 claros + 4 oscuros), Papelera con restauración y Backup `.zip` manual/automático rotativo.
- **Diseño Responsivo:** Adaptado a móvil y tablet, en orientación vertical y horizontal.

## Desarrollo y Pruebas

```bash
flutter pub get
flutter analyze
flutter test
```

### Compilar APK limpio de producción (sin datos de prueba)

```bash
flutter build apk --release
```

### Especificación completa

Consulta [PROMPT_MAESTRO.md](PROMPT_MAESTRO.md) para la arquitectura, modelo relacional SQLite y plan completo por fases.
