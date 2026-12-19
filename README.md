
# AgendaTurnos - Portafolio Técnico DevOps

## 1. Descripción del proyecto

AgendaTurnos es una aplicación web estática de demostración académica que representa un sistema de reserva de horas médicas.

El proyecto utiliza HTML5, CSS3, Nginx y Docker para implementar una solución sencilla que permite visualizar una interfaz de reservas y simular el ingreso de datos de un paciente.

El propósito de este portafolio es aplicar prácticas de integración continua (CI), entrega y despliegue continuo (CD), contenedorización, verificación operativa y evaluación del desempeño de sistemas.

**Importante:** la aplicación no utiliza API, base de datos ni servicios externos. Los datos ingresados en el formulario son demostrativos y no se almacenan.

## 2. Objetivos

- Implementar una aplicación web estática mediante contenedores Docker.
- Automatizar la construcción y validación del proyecto utilizando GitHub Actions.
- Configurar un proceso de despliegue controlado.
- Verificar la disponibilidad del servicio mediante una página de comprobación.
- Analizar registros y consumo de recursos del contenedor.
- Evaluar la estabilidad operativa y proponer mejoras basadas en evidencias.

## 3. Tecnologías utilizadas

| Tecnología | Aplicación |
|---|---|
| HTML5 | Estructura de la interfaz web. |
| CSS3 | Diseño visual y adaptación responsive. |
| Nginx | Servidor web estático. |
| Docker | Construcción y ejecución de contenedores. |
| Docker Compose | Administración del servicio. |
| Git | Control de versiones. |
| GitHub | Repositorio del proyecto. |
| GitHub Actions | Automatización del pipeline CI/CD. |
| PowerShell | Ejecución de comandos y pruebas locales. |

## 4. Arquitectura del proyecto

La solución utiliza una arquitectura sencilla basada en un único servicio web.

El contenedor ejecuta Nginx y publica la aplicación estática mediante el puerto 80 interno.

El servicio se expone localmente mediante el puerto 8080 del equipo.

```text
Usuario
   |
   v
Navegador web
   |
   v
http://localhost:8080
   |
   v
Docker Compose
   |
   v
Contenedor AgendaTurnos
   |
   v
Nginx
   |
   +---- index.html
   |
   +---- styles.css
   |
   +---- verificacion.html
```

## 5. Estructura de directorios

```text
AgendaTurnos-DevOps/
│   .dockerignore
│   .gitignore
│   docker-compose.yml
│   Dockerfile
│   README.md
│   
├───.github
│   └───workflows
│           ci-pipeline.yml
│           
├───evidencias
└───src
        index.html
        styles.css
        verificacion.html
```

## 6. Ejecución de la aplicación

### Requisitos previos

- Docker Desktop instalado y funcionando.
- Docker Compose disponible.
- Git instalado.
- Sistema operativo Windows con PowerShell.

### Construir y levantar el servicio

Desde la raíz del proyecto ejecutar:

```powershell
docker compose up -d --build
```

### Comprobar el estado del contenedor

```powershell
docker compose ps
```

### Acceder a la aplicación

Página principal:

http://localhost:8080

Página de verificación:

http://localhost:8080/verificacion.html

### Consultar los registros

```powershell
docker logs agendaturnos
```

### Consultar el consumo de recursos

```powershell
docker stats --no-stream agendaturnos
```

### Detener el servicio

```powershell
docker compose down
```

## 7. Verificación operativa

El proyecto incorpora una página independiente denominada `verificacion.html`.

Este recurso permite comprobar que Nginx está entregando contenido correctamente.

Docker Compose utiliza un healthcheck para consultar periódicamente este recurso dentro del contenedor.

La verificación operativa considera:

- Disponibilidad de la página principal.
- Acceso a la página de verificación.
- Respuesta ante solicitudes de rutas inexistentes.
- Estado de salud del contenedor.
- Registros generados por Nginx.

Los resultados de estas comprobaciones se incorporarán posteriormente como evidencias.

## 8. Integración y despliegue continuo

El proyecto contempla un pipeline automatizado mediante GitHub Actions.

Se consideran tres etapas:

1. **Build:** construcción y validación de la imagen Docker.
2. **Test:** comprobaciones automatizadas de los archivos y recursos de la aplicación.
3. **Deploy:** despliegue controlado en la rama principal, condicionado a la aprobación de las etapas anteriores.

El workflow se documentará y verificará mediante ejecuciones reales en GitHub Actions.

## 9. Seguridad

Se consideran las siguientes prácticas iniciales:

- No almacenar credenciales ni contraseñas en el repositorio.
- Excluir archivos `.env` mediante `.gitignore`.
- Utilizar `.dockerignore` para reducir el contexto de construcción.
- Limitar la publicación del servicio a la interfaz local mediante `127.0.0.1`.
- Incorporar la opción `no-new-privileges` en Docker Compose.
- Utilizar una imagen ligera de Nginx.
- Mantener el alcance de la aplicación limitado a contenido demostrativo.

## 10. Evaluación del desempeño

La evaluación del desempeño considera el análisis de:

- Consumo de CPU.
- Consumo de memoria.
- Registros de ejecución.
- Disponibilidad del servicio.
- Respuestas ante solicitudes válidas e inexistentes.

Se realizarán tres mediciones en distintos momentos de ejecución.

Los resultados se registrarán y compararán para identificar posibles variaciones en el comportamiento del servicio.

No se incorporarán valores estimados ni resultados que no hayan sido obtenidos mediante pruebas.

## 11. Evidencias

La carpeta `evidencias/` almacenará los registros visuales y resultados obtenidos durante la implementación y evaluación.

Se consideran evidencias de:

- Ejecuciones del pipeline CI/CD.
- Construcción y despliegue del contenedor.
- Verificación de disponibilidad.
- Análisis de registros.
- Mediciones de CPU y memoria.
- Pruebas de estabilidad operativa.

## 12. Alcance y limitaciones

AgendaTurnos es un proyecto académico de demostración.

No implementa:

- Persistencia de información.
- Base de datos.
- API o backend.
- Autenticación de usuarios.
- Gestión de reservas reales.
- Integración con sistemas médicos externos.

Su finalidad es demostrar la aplicación de conceptos de DevOps sobre una aplicación web estática.

## 13. Repositorio

Repositorio del proyecto:

https://github.com/anmunozc/AgendaTurnos

---

**Proyecto académico - Evaluación del desempeño de sistemas**

AgendaTurnos | DevOps

## Flujo de trabajo mediante Pull Request

El proyecto utiliza GitHub Actions para validar los cambios antes de integrarlos en la rama principal.

El flujo de trabajo contempla dos escenarios:

- **Pull Request hacia main:** ejecuta los jobs Build y Test para comprobar la construcción de la imagen Docker y validar la configuración de la aplicación. El job Deploy no se ejecuta.
- **Push hacia main:** ejecuta Build, Test y Deploy, incluyendo la verificación de disponibilidad del servicio mediante HTTP.

Este mecanismo permite revisar y validar los cambios antes de incorporarlos a la rama principal, manteniendo una separación entre integración continua y despliegue.
