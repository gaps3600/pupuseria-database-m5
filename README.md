#  Sistema de Gestión Gastronómica - El Sabor Cuzcatleco

Este repositorio contiene el diseño, normalización e implementación de la base de datos relacional para la pupusería tradicional **"El Sabor Cuzcatleco"**, desarrollada como actividad práctica para el Módulo 5 de Bases de Datos.

---

##  Paso 1: Caso de Uso y Análisis de Requerimientos

### 1. Descripción del Escenario Real
El proyecto se enfoca en la gestión operativa de una pupusería típica en El Salvador. Actualmente, el negocio maneja de forma manual (en cuadernos físicos) el registro de sus clientes de mesa, el menú de platillos (pupusas de maíz, arroz, atoles y antojos típicos) y las órdenes de comida diarias que solicita cada comensal.

### 2. El Problema Detectado (Inconsistencias y Redundancia)
Al llevar el control en papel, el negocio sufre de problemas críticos de datos (técnicamente conocidos como anomalías):
* **Redundancia:** Si un cliente frecuente visita el local varias veces en la semana, el personal debe reescribir su nombre, apellido y teléfono en el cuaderno por cada orden, desperdiciando almacenamiento y tiempo.
* **Anomalía de Actualización:** Si un cliente cambia su número de teléfono, este queda desactualizado en las hojas de registros anteriores, generando información contradictoria e inconsistente.
* **Anomalía de Eliminación:** Si se destruye o se elimina la página de un pedido histórico por limpieza, se borran también por completo los datos de contacto del cliente, perdiendo su historial para siempre.

### 3. La Solución Tecnológica Propuesta
La solución consiste en diseñar e implementar una **Base de Datos Relacional en PostgreSQL**. Esto permitirá fragmentar la información en contenedores lógicos independientes (tablas) para eliminar la redundancia y garantizar la integridad:
1. **Tabla Clientes:** Para registrar a los usuarios una única vez.
2. **Tabla Platillos:** Un catálogo con los productos del menú y sus precios estables.
3. **Tabla Pedidos:** Un contenedor que conecte de forma inteligente qué cliente consumió y qué platillos específicos ordenó mediante relaciones de llaves.

##  Paso 2: Proceso de Normalización (Hacia 3FN)

Para garantizar la integridad y optimizar el almacenamiento del sistema, se transformó la estructura manual aplicando las tres Formas Normales:

### 1. Primera Forma Normal (1FN - Atomicidad)
* **Acción:** Se eliminaron los grupos repetitivos y campos compuestos. Los pedidos que contenían listas de alimentos en una sola celda se descompusieron en registros individuales con valores atómicos. Se definieron los identificadores únicos (PK) para cada entidad.

### 2. Segunda Forma Normal (2FN - Dependencia Funcional)
* **Acción:** Con la 1FN consolidada, se identificó que los datos del cliente (nombre, teléfono) y los datos del menú (nombre del platillo, precio) no dependían de la clave del pedido. Se crearon las tablas independientes `clientes` y `platillos`, donde cada atributo no clave depende estrictamente de su propia clave primaria.

### 3. Tercera Forma Normal (3FN - Independencia de Columnas)
* **Acción:** Se eliminaron las dependencias transitivas entre columnas no clave. El cálculo de cantidades y la asociación directa entre un pedido y los múltiples platillos del menú se delegaron a una tabla asociativa intermedia denominada `detalles_pedidos`, logrando un esquema completamente normalizado en 3FN libre de anomalías.

##  Paso 3: Modelo Entidad-Relación (MER) y Arquitectura de Tablas

El diseño lógico de la base de datos se compone de 4 tablas interconectadas que garantizan la integridad referencial y eliminan las dependencias transitivas:

1. **TABLA: `clientes`**
   * `id_cliente` (INT, PK) -> Identificador único del comensal.
   * `nombre` (VARCHAR) -> Nombre completo del cliente.
   * `correo` (VARCHAR) -> Correo electrónico (Único).
   * `telefono` (VARCHAR) -> Teléfono de contacto.

2. **TABLA: `platillos`**
   * `id_platillo` (INT, PK) -> Código único del producto del menú.
   * `nombre_platillo` (VARCHAR) -> Nombre de la especialidad (comida/bebida).
   * `precio` (DECIMAL) -> Precio de venta del producto.

3. **TABLA: `pedidos`**
   * `id_pedido` (INT, PK) -> Número único de orden o factura.
   * `fecha_pedido` (DATE) -> Fecha de realización de la orden.
   * `id_cliente` (INT, FK) -> Relación con el cliente que generó la orden.

4. **TABLA: `detalles_pedidos`**
   * `id_detalle` (INT, PK) -> Identificador único de línea de detalle.
   * `id_pedido` (INT, FK) -> Vinculación con la cabecera del pedido.
   * `id_platillo` (INT, FK) -> Vinculación con el platillo consumido.
   * `cantidad` (INT) -> Unidades solicitadas de dicho platillo.

###  Cardinalidades Establecidas
* **Clientes a Pedidos (1:N):** Un cliente puede registrar muchos pedidos a lo largo del tiempo, pero un pedido específico pertenece a un único cliente.
* **Pedidos a Platillos (N:M):** Un pedido puede contener múltiples platillos del menú, y un platillo puede ser incluido en múltiples pedidos diferentes. Esta relación se rompe físicamente mediante la tabla asociativa `detalles_pedidos` (transformándose en dos relaciones de 1:N).