# ClearTime 🕒

> Prototipo funcional para el módulo de Desarrollo de Interfaces (2º DAM).

Este repositorio contiene el código fuente y la documentación del proyecto **ClearTime**, una aplicación de gestión de horarios y fichajes diseñada con un enfoque moderno y amigable.

## 📂 Documentación

Toda la documentación requerida para la entrega, incluyendo la justificación de decisiones técnicas, comparativa con el diseño original y dificultades encontradas, se encuentra detallada en la carpeta de documentación:

📄 **[Leer Memoria Técnica del Proyecto](documentation/MEMORIA_TECNICA.md)**

## 🚀 Características Técnicas

*   **Framework:** Flutter
*   **Lenguaje:** Dart
*   **Arquitectura:** Modular basada en Widgets.
*   **Navegación:** `PageView` + `BottomNavigationBar` con persistencia de estado.
*   **Diseño:** 
    *   Tema personalizado (`ThemeData`) fiel a la guía de estilo.
    *   Diseño Responsivo (Mobile & Tablet/Desktop) usando `LayoutBuilder`.
    *   Efectos visuales avanzados (Glassmorphism, Animaciones implícitas).
*   **Plataformas:** Android, iOS, Web, Linux, Windows, macOS.

## 🛠 Instalación y Ejecución

1.  **Clonar el repositorio:**
    ```bash
    git clone https://github.com/tu-usuario/cleartime.git
    cd cleartime
    ```

2.  **Instalar dependencias:**
    ```bash
    flutter pub get
    ```

3.  **Ejecutar la aplicación:**
    ```bash
    flutter run
    ```

## 📸 Capturas / Estructura

El proyecto sigue una estructura limpia:
*   `lib/screens`: Pantallas principales (Login, Home, Gestión, etc.).
*   `lib/core`: Constantes de diseño (Colores, Tipografía).
*   `lib/main.dart`: Punto de entrada y configuración del Tema.

---
*Este proyecto es una entrega académica para el ciclo de Grado Superior en Desarrollo de Aplicaciones Multiplataforma.*

