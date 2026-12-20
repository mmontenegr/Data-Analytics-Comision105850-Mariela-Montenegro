# RetailPro – Análisis de Datos con SQL

Proyecto final del curso **Data Analytics – Comisión 105850** (Coderhouse).
**Autora:** Mariela Montenegro

## 📌 Descripción del proyecto

RetailPro es una cadena de retail ficticia cuyo objetivo es tomar decisiones basadas en datos sobre ventas, clientes, productos e inventario.

## 🎯 Objetivos

1. Diseñar y crear la base de datos relacional de RetailPro.
2. Cargar y validar los datos (limpieza, duplicados, nulos, consistencia).
3. Construir consultas SQL que respondan preguntas de negocio.
4. Generar insumos para visualización y toma de decisiones.

## 🗂️ Estructura del repositorio

```
├── sql/                                                 #Archivos necesarios para el armado y consulta de la base de datos
│   ├── ventas_tech_db.sql                               # Creación de la base SqlServer Ventas_Tech_DB 
│   ├── m4_consultas_negocio.sql                         # Consultas de Negocio
│   ├── m5_consultas_joins.sql                           # Consultas con JOINs para el proyecto
├── data/                                                # Datasets (CSV/Excel)
│   ├── Pipeline_ETL_Dataset.xlsx                        # Creación de la base SqlServer Ventas_Tech_DB 
├── docs/                                                # Distintos informes del proyecto
│   ├── Informe de Analisis de Datos - RetailPro.pdf     # Análisis inicial del negocio
│   ├── Modelo de Datos - RetailPro.pdf                  # Informes detallado de la base de datos
│   ├── Boceto del Dashboard RetailPro.jpg               # Boceto del Dashboard para la gerencia comercial
├── powerbi/                                             # Tableros en PowerBi
│   ├── Pipeline_ETL_Mariela_Montenegro.pbix             # Tablero Powerbi en donde se hizo la limpieza de datos inicial
│   ├── Mariela_Montenegro_Checkpoint2.pbix              # Tablero Powerbi con el armado del modelo de datos y primer informe
└── README.md
```

## 🧱 Modelo de datos

Entidades principales (ajustar a tu esquema):

| Tabla | Descripción |
|---|---|
| `clientes` | Datos de los clientes |
| `productos` | Catálogo, categoría y precio |
| `ventas` / `pedidos` 
| `territorios` | Jerarquias Geográficas: Territorios -> Zonas -> Regiones -> Paises |


## 🛠️ Herramientas utilizadas

| Herramienta | Uso |
|---|---|
| **SQL (SQL Server)** | Modelado, carga y consultas |
| **Excel / CSV** | Fuente y revisión de datos |
| **Power BI / Tableau / Looker Studio** | Visualización de resultados |
| **Git y GitHub** | Control de versiones y publicación |


## ⚙️ Requisitos previos

- Motor de base de datos instalado (Sql Server).
- Un cliente SQL o acceso a la terminal.
- Git para clonar el repositorio.

## ▶️ Cómo ejecutar los scripts SQL

### 1. Clonar el repositorio

```bash
git clone https://github.com/mmontenegr/Data-Analytics-Comision105850-Mariela-Montenegro.git
cd Data-Analytics-Comision105850-Mariela-Montenegro
```

### 2. Ejecutar los scripts **en orden**

**Desde un cliente gráfico:**
1. Abrí una conexión a tu servidor.
2. Abrí cada archivo `.sql` de la carpeta `sql/`.
3. Ejecutalos en el orden:

   - ventas_tech_db.sql (Creacion de la base y carga de datos iniciales)
   - m4_consultas_negocio.sql (consultas de negocio)
   - m5_consultas_joins.sql


## 📊 Resultados y análisis mediante consultas:

- Top 5 productos por ingresos
- Mes con mayor facturación
- Segmento de clientes más rentable


## 📊 Insumos de Visualización - Tablero Power BI

- Desde la carpeta `powerbi/` se puede descargar el archivo "Mariela_Montenegro_Checkpoint2.pbix" para ver los datos cargados desde el archivo Excel, el modelo de datos y un primer informe creado para el análisis de la gerencia.

## 👩‍💻 Autora

**Mariela Montenegro**
GitHub: [@mmontenegr](https://github.com/mmontenegr)
