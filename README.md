# Inventarios App

Aplicación móvil y web desarrollada en **Flutter** con arquitectura basada en **Atomic Design** para la gestión de inventarios, conectada a una API REST construida con **Node.js, Prisma y PostgreSQL** desplegada en **Render**.

## Funcionalidades

- **Tema Material 3** personalizado y sistema de espaciados consistente.
- **Listado de inventario** con búsqueda en tiempo real por nombre o SKU.
- **Resumen de totales** (total de productos, unidades, stock bajo y sin stock).
- **Filtros rápidos** por estado de stock (`Todos`, `Disponible`, `Stock bajo`, `Sin stock`).
- **Formulario CRUD** para crear, editar y eliminar productos con validaciones.
- **Persistencia en la nube** mediante `ProductService` conectado a la API REST en Render.

## Estructura principal (`lib/`)

- `core/models/product.dart`: Modelo `Product` con serialización `fromJson` y `toJson`.
- `core/services/product_service.dart`: Cliente HTTP (`GET`, `POST`, `PUT`, `DELETE`).
- `core/theme/`: Configuración de tema y espaciados.
- `ui/atoms/`: Componentes básicos (`app_button`, `app_text_field`, `stock_badge`).
- `ui/moleculas/`: Componentes compuestos (`product_card`, `stat_card`, `empty_state`).
- `ui/pages/`: Pantallas principales (`inventory_page`, `product_form_page`).

## Requisitos y ejecución

1. Clonar el repositorio:
   ```bash
   git clone [https://github.com/0950557934-ops/inventarios-app.git](https://github.com/0950557934-ops/inventarios-app.git)
   cd inventarios_app