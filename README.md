# Laboratorio de DevSecOps: De Docker a Kubernetes

Este proyecto es un laboratorio práctico que demuestra un flujo de trabajo de DevSecOps, cubriendo el ciclo de vida completo del desarrollo de software, desde el desarrollo local hasta la producción en un clúster de Kubernetes.

El laboratorio incluye dos servicios de ejemplo: `user-service` y `order-service`.

## Flujo de Trabajo

El flujo de trabajo se divide en las siguientes etapas:

1.  **Desarrollo Local:** Utiliza Docker y Docker Compose para construir y probar los servicios en un entorno local.
2.  **Seguridad de la Cadena de Suministro (Supply Chain Security):**
    *   **SBOM (Software Bill of Materials):** Genera un SBOM para los servicios utilizando `syft` para tener un inventario de todos los componentes de software.
    *   **Análisis de Vulnerabilidades (SCA):** Escanea las imágenes de los contenedores en busca de vulnerabilidades conocidas utilizando `grype`.
    *   **Firma de Imágenes:** Firma las imágenes de los contenedores utilizando `cosign` para garantizar su integridad y autenticidad.
3.  **Integración Continua (CI):** Un pipeline de CI local (simulado con `make` y scripts de shell) automatiza la construcción, prueba, securitización y publicación de las imágenes de los contenedores en un registro.
4.  **Despliegue en Kubernetes:** Despliega los servicios en un clúster de Kubernetes local (Minikube).

## Estructura del Proyecto

*   `server.py`: El código fuente de la aplicación para los servicios.
*   `healthcheck.py`: Un script para verificar el estado de salud de los servicios.
*   `docker/Dockerfile.python-template`: La plantilla de Dockerfile utilizada para construir las imágenes de los contenedores.
*   `k8s/`: Contiene los manifiestos de despliegue de Kubernetes para los servicios.
*   `Makefile`: Contiene los comandos para orquestar el flujo de trabajo de DevSecOps.
*   `scripts/`: Contiene varios scripts de ayuda.
*   `requirements.txt`: Las dependencias de Python.

## Uso

El `Makefile` es el punto de entrada principal para interactuar con el proyecto. A continuación se presentan los comandos más importantes:

*   `make dev SERVICE=<service-name>`: Ejecuta el flujo de trabajo de desarrollo local para un servicio específico.
*   `make ci SERVICE=<service-name>`: Ejecuta el pipeline de CI completo para un servicio específico.
*   `make clean`: Limpia los artefactos generados.

Para obtener una lista completa de los comandos disponibles, consulte el `Makefile`.
