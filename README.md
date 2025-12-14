# Proyecto Final – Datos Masivos

Este repositorio contiene el soporte técnico del Proyecto Final del curso
Datos Masivos, donde se implementa una solución básica de Big Data utilizando
Google Cloud Platform (GCP).

## Arquitectura

- Google Cloud Storage: almacenamiento del dataset
- BigQuery: limpieza y análisis de datos
- Python (Jupyter, pandas, matplotlib, seaborn): visualización

## Contenido del repositorio

- `sql/`: consultas SQL utilizadas en BigQuery
- `notebooks/`: notebooks de Python para visualización
- `screenshots/`: evidencia visual del laboratorio
- `dataset/`: información del dataset utilizado
- `evidence/`: documentación adicional (video, capturas, etc.)

## Requisitos previos

- Python 3.10+ instalado
- [Google Cloud SDK (gcloud)](https://cloud.google.com/sdk) instalado y configurado
- Cuenta de Google Cloud con acceso al proyecto del curso

## Configuración del entorno local

Desde la carpeta raíz del proyecto (por ejemplo `ruta/a/tu/proyecto`):

```bash
cd ruta/a/tu/proyecto

# 1. Crear entorno virtual (solo la primera vez)
python3 -m venv .venv

# 2. Activar entorno virtual (cada vez que se trabaje)
source .venv/bin/activate

# 3. Actualizar pip e instalar dependencias
pip install --upgrade pip
pip install \
    jupyter ipykernel \
    pandas matplotlib seaborn \
    google-cloud-bigquery google-cloud-storage \
    google-cloud-bigquery-storage db-dtypes pyarrow

# 4. Registrar el kernel de Jupyter (solo una vez)
python -m ipykernel install --user \
  --name datos_masivos_env \
  --display-name "Python (Datos_Masivos)"
```

## Autenticación con Google Cloud

```bash
# 1. Inicializar configuración de gcloud (si no lo ha hecho)
gcloud init

# 2. Autenticación para Application Default Credentials
gcloud auth application-default login

# 3. Establecer el proyecto de trabajo
gcloud config set project TU_ID_DE_PROYECTO

# (Opcional) Asociar el proyecto a las credenciales por defecto
gcloud auth application-default set-quota-project TU_ID_DE_PROYECTO
```

Los notebooks usan el cliente de BigQuery de esta forma:

```python
from google.cloud import bigquery
import pandas as pd
import matplotlib.pyplot as plt
import seaborn as sns

client = bigquery.Client()
```

Mientras el entorno esté activado y `gcloud` configurado, el cliente
utilizará las credenciales de tu usuario.

## Uso de notebooks

Con el entorno activado:

```bash
cd ruta/a/tu/proyecto
source .venv/bin/activate

# Lanzar Jupyter
jupyter notebook  # o jupyter lab
```

En Jupyter selecciona el kernel:

- `Python (Datos_Masivos)`

Luego abre los notebooks dentro de `notebooks/`.

## Dataset

Consumer Complaint - Finance (Kaggle)

La información específica del dataset se documenta en `dataset/README.md`.

## Autor

Sandro Darío Alvarado Lizano
