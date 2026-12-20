# AgendaTurnos – Portafolio Técnico DevOps

## 1. Descripción del proyecto

AgendaTurnos es una aplicación web estática de demostración académica que representa un portal de información y solicitud de horas médicas.

El proyecto utiliza HTML5, CSS3, Nginx y Docker para implementar una interfaz web de reservas y simular el ingreso de datos de un paciente.

Su propósito es aplicar y demostrar prácticas de integración continua (CI), despliegue controlado (CD), contenedorización, verificación operativa, análisis de registros y evaluación del desempeño de servicios.

**Importante:** la aplicación no utiliza API, base de datos ni servicios externos. Los datos ingresados en el formulario son demostrativos y no se almacenan. Por lo tanto, no permite gestionar reservas médicas reales.

## 2. Objetivos

- Implementar una aplicación web estática mediante contenedores Docker.
- Automatizar la construcción y validación del proyecto utilizando GitHub Actions.
- Configurar un proceso de despliegue controlado mediante Docker Compose.
- Verificar la disponibilidad del servicio mediante una página de comprobación y solicitudes HTTP.
- Analizar los registros de Nginx y el consumo de recursos del contenedor.
- Evaluar la estabilidad operativa a partir de pruebas controladas.
- Proponer mejoras técnicas y operativas sustentadas en los resultados del monitoreo.

## 3. Tecnologías utilizadas

| Tecnología | Aplicación |
|---|---|
| HTML5 | Estructura de la interfaz web. |
| CSS3 | Diseño visual y adaptación responsive. |
| Nginx | Servidor web para entregar el contenido estático. |
| Docker | Construcción y ejecución del contenedor. |
| Docker Compose | Configuración y administración del servicio. |
| Git | Control de versiones. |
| GitHub | Repositorio del proyecto. |
| GitHub Actions | Automatización del pipeline CI/CD. |
| PowerShell | Ejecución de comandos y pruebas locales. |

## 4. Arquitectura del proyecto

La solución utiliza una arquitectura sencilla basada en un único servicio web.

El contenedor ejecuta Nginx y publica la aplicación estática mediante el puerto 80 interno. Docker Compose permite acceder al servicio desde el equipo local mediante el puerto 8080, limitado a la interfaz de loopback.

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
│
├── .github/
│   └── workflows/
│       └── ci-cd.yml
│
├── evidencias/
│
├── src/
│   ├── index.html
│   ├── styles.css
│   └── verificacion.html
│
├── .dockerignore
├── .gitignore
├── docker-compose.yml
├── Dockerfile
└── README.md
```

## 6. Requisitos previos

Para ejecutar el proyecto localmente se requiere:

- Docker Desktop instalado y en funcionamiento.
- Docker Compose disponible.
- Git instalado.
- Windows con PowerShell, o un entorno compatible con Docker.

## 7. Instalación y ejecución

Clonar el repositorio:

```powershell
git clone https://github.com/anmunozc/AgendaTurnos.git
```

Ingresar al directorio:

```powershell
cd AgendaTurnos
```

Construir la imagen y levantar el servicio:

```powershell
docker compose up -d --build
```

Comprobar el estado del contenedor:

```powershell
docker compose ps
```

Acceder a la aplicación desde el navegador:

- Página principal: http://localhost:8080
- Página de verificación: http://localhost:8080/verificacion.html

Detener y eliminar los contenedores:

```powershell
docker compose down
```

## 8. Verificación y monitoreo operativo

El proyecto incorpora una página independiente denominada `verificacion.html`, utilizada para comprobar que Nginx entrega correctamente el contenido del servicio.

Docker Compose utiliza un mecanismo de healthcheck que consulta periódicamente este recurso desde el interior del contenedor.

Los principales comandos utilizados para el monitoreo son:

**Consultar los registros de Nginx:**

```powershell
docker logs agendaturnos
```

**Consultar el consumo de recursos:**

```powershell
docker stats --no-stream agendaturnos
```

**Comprobar el estado del servicio:**

```powershell
docker compose ps
```

**Realizar pruebas HTTP:**

```powershell
curl.exe -sS -o NUL -w "Pagina principal: HTTP %{http_code}`n" http://localhost:8080/

curl.exe -sS -o NUL -w "Pagina de verificacion: HTTP %{http_code}`n" http://localhost:8080/verificacion.html

curl.exe -sS -o NUL -w "Ruta inexistente: HTTP %{http_code}`n" http://localhost:8080/ruta-inexistente
```

Estas comprobaciones permiten revisar la disponibilidad de los recursos, identificar respuestas HTTP inesperadas, analizar los registros del servidor y observar el comportamiento del contenedor.

## 9. Integración y despliegue continuo (CI/CD)

El proyecto utiliza GitHub Actions para automatizar la construcción, validación y despliegue de la aplicación.

El workflow se encuentra en:

```text
.github/workflows/ci-cd.yml
```

Se ejecuta ante los siguientes eventos:

- `push` a la rama `main`.
- `pull_request` dirigido a la rama `main`.
- `workflow_dispatch`, para iniciar una ejecución manual.

El pipeline está organizado en tres jobs:

| Job | Función |
|---|---|
| Build | Descarga el código fuente, verifica los archivos principales y construye la imagen Docker. |
| Test | Comprueba elementos de la estructura HTML, los estilos CSS, la configuración de Docker Compose y realiza una construcción de prueba. |
| Deploy | Levanta la aplicación, comprueba su disponibilidad mediante solicitudes HTTP, revisa el estado del contenedor y sus registros y ejecuta la limpieza del entorno. |

### Condiciones de ejecución

**Pull Request hacia main:**

Ejecuta los jobs Build y Test. El job Deploy no se ejecuta, permitiendo validar los cambios antes de integrarlos a la rama principal.

**Push hacia main:**

Ejecuta Build, Test y Deploy, siempre que las etapas anteriores finalicen correctamente.

El job Deploy depende de Build y Test mediante `needs: [build, test]` y cuenta con una condición que restringe su ejecución a eventos distintos de Pull Request en la rama `main`.

Además, el workflow utiliza permisos de solo lectura para el contenido del repositorio y un mecanismo de control de concurrencia para evitar ejecuciones simultáneas del mismo grupo.

El proceso de despliegue se realiza en un entorno simulado dentro del runner de GitHub Actions, sin utilizar infraestructura externa. Al finalizar, se ejecuta `docker compose down` para limpiar los recursos utilizados.

## 10. Resultados de las pruebas y monitoreo

Durante la evaluación se realizaron pruebas de construcción, despliegue, disponibilidad, análisis de registros y consumo de recursos.

### Resultados del pipeline

Se verificaron dos escenarios:

- Pull Request hacia `main`: ejecución exitosa de Build y Test, sin ejecutar Deploy.
- Push hacia `main`: ejecución exitosa de Build, Test y Deploy.

En una de las ejecuciones verificadas, los tres jobs finalizaron correctamente en un tiempo total de 1 minuto y 22 segundos.

### Resultados de disponibilidad

| Recurso o solicitud | Resultado HTTP |
|---|---:|
| Página principal (`/`) | 200 |
| Página de verificación (`/verificacion.html`) | 200 |
| Ruta inexistente (`/ruta-inexistente`) | 404 |

La respuesta HTTP 404 corresponde al comportamiento esperado cuando se solicita una dirección que no existe.

También se observaron solicitudes periódicas del healthcheck hacia `verificacion.html`, con respuestas HTTP 200.

### Resultados de consumo de recursos

Se realizaron tres mediciones mediante `docker stats --no-stream`, en distintos momentos de ejecución:

| Indicador | Medición 1 | Medición 2 | Medición 3 |
|---|---:|---:|---:|
| CPU | 0,00 % | 0,00 % | 0,00 % |
| Memoria utilizada | 9,02 MiB | 8,668 MiB | 8,664 MiB |
| Uso de memoria | 0,12 % | 0,11 % | 0,11 % |
| PIDs | 9 | 9 | 9 |

La primera medición se realizó después del reinicio del servicio; la segunda, después de 20 solicitudes HTTP; y la tercera, luego de dos minutos sin nuevas solicitudes.

Los resultados mostraron un consumo bajo y estable de CPU y memoria durante el escenario evaluado. No se identificaron señales de degradación en estas mediciones.

### Análisis de registros

La revisión de los registros de Nginx permitió identificar:

- Mensajes informativos asociados al inicio del servidor.
- Solicitudes exitosas a la página principal y a la página de verificación.
- Comprobaciones periódicas del healthcheck con respuesta HTTP 200.
- Solicitudes HTTP 404 asociadas a recursos inexistentes, como `favicon.ico` y la ruta utilizada durante la prueba controlada.

Los registros de error relacionados con recursos inexistentes no comprometieron la disponibilidad del servicio durante las pruebas.

**Conclusión del monitoreo:** AgendaTurnos mantuvo un comportamiento estable durante las observaciones realizadas. Sin embargo, las pruebas corresponden a un entorno controlado y no permiten determinar el rendimiento del servicio ante condiciones de alta concurrencia o carga elevada.

## 11. Propuestas de mejora

A partir de los resultados del monitoreo se identificaron cuatro oportunidades de mejora:

1. **Mejorar la gestión y clasificación de los registros de Nginx:** incorporar los recursos faltantes, como `favicon.ico`, y establecer criterios para distinguir errores esperados de incidentes que requieran intervención.
2. **Fortalecer las pruebas del pipeline CI/CD:** ampliar las validaciones automatizadas para comprobar recursos estáticos y respuestas HTTP antes del despliegue.
3. **Establecer una línea base de consumo de recursos:** realizar mediciones periódicas y pruebas adicionales con distintos niveles de solicitudes para validar los umbrales preliminares de alerta.
4. **Formalizar un procedimiento de recuperación:** documentar las acciones para diagnosticar, recuperar y verificar el servicio ante una posible interrupción.

Estas propuestas buscan fortalecer la capacidad de monitoreo, validación y recuperación sin atribuir al servicio fallas que no fueron observadas durante las pruebas.

## 12. Seguridad

El proyecto considera las siguientes prácticas:

- No almacenar credenciales ni contraseñas en el repositorio.
- Excluir archivos `.env` mediante `.gitignore`.
- Utilizar `.dockerignore` para reducir el contexto de construcción.
- Limitar la publicación del servicio a la interfaz local mediante `127.0.0.1`.
- Incorporar la opción `no-new-privileges` en la configuración de Docker Compose.
- Utilizar una imagen ligera de Nginx.
- Mantener el alcance de la aplicación limitado a contenido demostrativo.

## 13. Evidencias

La carpeta `evidencias/` contiene registros visuales y resultados obtenidos durante la implementación y evaluación del proyecto.

Las evidencias documentan:

- Ejecuciones del pipeline CI/CD en GitHub Actions.
- Validación mediante Pull Request e integración en `main`.
- Construcción y despliegue del contenedor.
- Acceso a la página principal y a la página de verificación.
- Resultados de solicitudes HTTP.
- Registros generados por Nginx.
- Mediciones de CPU, memoria, red, I/O y procesos.
- Pruebas de estabilidad operativa.

## 14. Alcance y limitaciones

AgendaTurnos es un proyecto académico de demostración orientado a la aplicación de prácticas DevOps.

La aplicación no implementa:

- Persistencia de información.
- Base de datos.
- API o backend.
- Autenticación de usuarios.
- Gestión de reservas reales.
- Integración con sistemas médicos externos.

Su finalidad es demostrar la automatización del ciclo de construcción, validación y despliegue de una aplicación web estática, junto con el monitoreo y evaluación de su comportamiento operativo.

## 15. Repositorio

Repositorio del proyecto:

https://github.com/anmunozc/AgendaTurnos

---

**Proyecto académico – DevOps**

**AgendaTurnos | Ingeniería en Informática**